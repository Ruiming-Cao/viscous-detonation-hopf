"""Bounded, resumable local kernel replay for the 2708 frozen rows."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from pathlib import Path
import argparse
import json
import msvcrt
import os
import runpy
import time

w=Path(__file__).resolve().parent
gen=runpy.run_path(str(w/"round2u-generate.py"))
core=runpy.run_path(str(w/"check-round2u.py"))
tail=core["prev"]["old"]["tail"]
N=2708
cache=core["build"]
rows=gen["rows"]
digest=core["digest"]
rootns="HopfSpec.MixedReport.FrozenRows.RowBatch"
def save(name,lines):
    gen["save"](rows/(name+".lean"),("\n".join(lines)+"\n").encode("utf8"))
    return name

def check_row(q):
    name=f"Round2uBatch{q:04}"
    if q==2706:
        save(name,["import Round2uWorstRow",f"namespace {rootns}","open LeftArc.WeightedBatch",
            "theorem r2706 : (∑ j : Row, |coeff 2706 j|) ≤ 8/10^11 :=",
            "  RowKernel.sum2706_bounds.2.le.trans (by norm_num)",f"end {rootns}"])
    else:
        gen["make_row"](q)
    core["run"](name)
    return q

def group_name(g):
    return f"Round2uGroup{g:02}"

def group(g):
    qs=[(32*g+i)%N for i in range(32)]
    s=[f"import Round2uBatch{q:04}" for q in qs]+[f"namespace {rootns}","open LeftArc.WeightedBatch",
        f"theorem group{g:02} (t : Fin 32) : (∑ j : Row, |coeff (⟨(32*{g}+t.val)%2708,Nat.mod_lt _ (by decide)⟩:Row) j|) ≤ 8/10^11 := by",
        "  fin_cases t"]+[f"  · exact r{q:04}" for q in qs]+[f"end {rootns}"]
    core["run"](save(group_name(g),s))

def finish():
    s=[f"import {group_name(g)}" for g in range(85)]+["import Round2uAssembly",
      f"namespace {rootns}","open LeftArc.WeightedBatch Set Metric",
      "theorem all_frozen_rows (q : Row) : (∑ j : Row, |coeff q j|) ≤ 8/10^11 := by",
      "  apply rows_of_groups _ q","  intro g t",
      "  fin_cases g"]+[f"  · exact group{g:02} t" for g in range(85)]+[
      "theorem orbit_from_variation (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j))",
      "    {β : ℝ} (hb : 0≤β) (room : (8/10^11:ℝ)+β < 109927979/10^9)",
      "    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) : HasMatchedOrbit := by",
      "  exact orbit_given_rows reports hb room all_frozen_rows variation",
      "#print axioms all_frozen_rows","#print axioms orbit_from_variation",f"end {rootns}"]
    core["run"](save("Round2uAllRows",s))

def dispatch(through,workers):
    core["run"]("Round2uRowBatch")
    completed=set()
    groups=set()
    active={}
    next_row=0
    status=cache/"row-queue.json"
    def snapshot(**extra):
        frontier=-1
        while frontier+1 in completed: frontier+=1
        tail["atomic"](status,json.dumps(dict(pid=os.getpid(),through=through,
            verified=len(completed),frontier=frontier,active=sorted(active.values()),
            groups=len(groups),time=time.time(),**extra)))
    try:
        with ThreadPoolExecutor(max_workers=workers) as pool:
            while next_row<=through or active:
                # A large behavioral-library import and reduction use multiple GiB per worker.
                # Keep the longer-standing interval queue running alongside this one.
                limit=workers if (tail["BUILD"]/"TailToZero.olean").exists() else min(workers,2)
                while next_row<=through and len(active)<limit and tail["free_memory"]()>5:
                    active[pool.submit(check_row,next_row)]=next_row
                    next_row+=1
                    snapshot()
                    if len(active)<limit: time.sleep(2)
                if not active:
                    time.sleep(10)
                    continue
                done,_=wait(active,timeout=25,return_when=FIRST_COMPLETED)
                for future in done:
                    q=future.result()
                    del active[future]
                    completed.add(q)
                    g=q//32
                    if g not in groups and all((32*g+t)%N in completed for t in range(32)):
                        group(g)
                        groups.add(g)
                snapshot()
        if through==N-1:
            finish()
        snapshot(finished=True)
    except BaseException as err:
        snapshot(error=str(err))
        raise

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--through",type=int,default=N-1,choices=range(N),metavar="ROW")
    parser.add_argument("--workers",type=int,default=4,choices=range(1,5))
    args=parser.parse_args()
    lock=cache/"row-queue.lock"
    with lock.open("a+b") as f:
        if not f.tell(): f.write(b"1"); f.flush()
        f.seek(0)
        msvcrt.locking(f.fileno(),msvcrt.LK_NBLCK,1)
        try: dispatch(args.through,args.workers)
        finally:
            f.seek(0)
            msvcrt.locking(f.fileno(),msvcrt.LK_UNLCK,1)
