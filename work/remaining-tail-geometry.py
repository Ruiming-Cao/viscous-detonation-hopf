"""Generate row and rectangle checks for the 164 archived matching segments."""
from hashlib import sha256
import json
from pathlib import Path

WORK=Path(__file__).resolve().parent
OUTPUT=WORK/"remaining-tail"
OUT=WORK.parent/"outputs"
MANIFEST_SHA="43b229bbaf1c1c77202c0f805db4f1757cbb33155288537f11775e7ed59a77a2"

def geometry(index,center,variation,links):
    nc,pc=center
    nv,pv=variation
    prefix=f"TailArc{index}"
    header=f"""import {prefix}Data
import Round2jChain

namespace HopfSpec.{prefix}
open Round2hTaylor PhysicalMatching TransitionNodes
set_option maxRecDepth 32768
set_option maxHeartbeats 0
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff
def arcIdx : Fin 256 := {index-416}
"""
    # Each computational check has a closed finite domain. Only the verified
    # pointwise equalities are lifted to equalities between boxes.
    states=[("cInlet",nc,"cTable","cState"),("inlet_state",nv,"table","state")]
    for name,n,table,state in states:
        header+=f"""
theorem {name} (s : Fin {n}) : inlet ({table} s 0)={state} s 0 := by
  apply funext
  fin_cases s <;> decide +kernel
"""
    header+=f"""
theorem inlet_columns (s : Fin {nv}) (j : Fin 4) : inlet (dir s 0 j)=columns s 0 j := by
  apply funext
  fin_cases s <;> revert j <;> decide +kernel
theorem cTube (s : Fin {nc}) : tubeCheck physical (cTable s 0) (cTable s 1) (1/{4*nc})=true := by
  fin_cases s <;> decide +kernel
theorem cEnd (s : Fin {nc}) : endCheck (cTable s 0) (cTable s 1) (cState s 3) {pc-1}=true := by
  fin_cases s <;> decide +kernel
theorem strict (s : Fin {nv}) :
    strictJetCheck (table s 0) (table s 1) (dir s 0) (dir s 1)=true := by
  fin_cases s <;> decide +kernel
theorem end_state (s : Fin {nv}) : endCheck (table s 0) (table s 1) (state s 3) {pv-1}=true := by
  fin_cases s <;> decide +kernel
theorem end_columns (s : Fin {nv}) : ∀ j : Fin 4,
    endCheck (dir s 0 j) (dir s 1 j) (columns s 3 j) {pv-1}=true := by
  fin_cases s <;> decide +kernel
"""
    for name,decl in links:
        n=nc if name in {"cStart","cLink","cReport"} else nv
        expr=(decl.replace("(index2 (0:Fin 2))","arcIdx").replace(" (0:Fin 2)","")
              .replace("(s : Fin 7)",f"(s : Fin {n-1})").replace(" 7 3 ",f" {n-1} 3 "))
        header+="theorem "+expr+"\n"
    return header+f"end HopfSpec.{prefix}\n"

def main():
    payload=(WORK/"round2k-replay"/"manifest.json").read_bytes()
    assert sha256(payload).hexdigest()==MANIFEST_SHA
    chunks=json.loads(payload)["chunks"]
    plan={}
    for c in chunks:
        for i in range(*c["arcs"]):
            key=(i,c["kind"])
            assert key not in plan
            plan[key]=(c["steps"],c["order"])
    # Specialize exactly the earlier signed endpoint, initial box and link
    # statements; the earlier transpose diagnostic was particular to its arcs.
    src=(OUT/"Round2nFirstLinks.lean").read_text("utf8")
    body=src.split("theorem cStart",1)[1].split("theorem transpose_gap",1)[0]
    links=[(decl.split()[0],decl.strip()) for decl in ("cStart"+body).strip().split("\ntheorem ")]
    assert [n for n,_ in links]==["cStart","vStart","idStart","cLink","vLink","dLink","cReport","dReport"]
    OUTPUT.mkdir(exist_ok=True)
    for i in range(507,671):
        path=OUTPUT/f"TailArc{i}Geometry.lean"
        code=geometry(i,plan[i,"center"],plan[i,"variation"],links)
        if not path.exists() or path.read_text("utf8")!=code:path.write_text(code,encoding="utf8")
    print("Generated 164 geometry modules from",MANIFEST_SHA)

if __name__=="__main__":main()
