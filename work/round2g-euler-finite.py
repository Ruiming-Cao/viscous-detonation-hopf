"""Partition finite arithmetic into bounded Boolean scans with one common soundness lemma."""
from pathlib import Path
out=Path(__file__).resolve().parents[1]/"outputs"
f=out/"CoarseEulerTables.lean"
head="namespace HopfSpec.CoarseEulerData\nset_option maxRecDepth 32768\nset_option maxHeartbeats 0\n"
end="end HopfSpec.CoarseEulerData\n"
def put(n,s):
    p=out/(n+".lean")
    if not p.exists() or p.read_text("utf8")!=s:p.write_text(s,encoding="utf8")
def finite(kind,total,size,imports,defs,expr,result):
    common="CoarseEuler"+kind+"Test"
    groups=(total+size-1)//size
    prefix=kind.lower()
    func=prefix+"Index"
    put(common,imports+head+defs+f"def {func} (b j : Nat) : Fin {total} := ⟨({size}*b+j)%{total},Nat.mod_lt _ (by decide)⟩\n"+end)
    parts=[]
    for i in range(groups):
        module="CoarseEuler"+kind+"Part"+str(i)
        parts.append(module)
        put(module,"import "+common+"\n"+head+
           f"theorem {prefix}Part{i} : allN (fun j => {expr} ({func} {i} j)) {size}=true := by decide +kernel\n"+end)
    text="".join("import "+m+"\n" for m in parts)+head
    text+=f"theorem {prefix}All (r : Fin {total}) : {expr} r=true := by\n"
    text+=f"  have h (b : Fin {groups}) : allN (fun j => {expr} ({func} b.val j)) {size}=true := by\n    fin_cases b\n"
    text+="".join(f"    · exact {prefix}Part{i}\n" for i in range(groups))
    text+=f"  let b : Fin {groups} := ⟨r.val/{size},by have := r.isLt; omega⟩\n"
    text+=f"  let j : Fin {size} := ⟨r.val%{size},Nat.mod_lt _ (by decide)⟩\n"
    text+=f"  have eqn : {func} b.val j.val=r := by\n    apply Fin.ext\n    change ({size}*(r.val/{size})+r.val%{size})%{total}=r.val\n    omega\n"
    text+=f"  have q := at_of_allN (h b) j.isLt\n  rw [eqn] at q\n  exact q\n"+result+end
    return [common,*parts],text
old=f.read_text("utf8")
start=old.index("theorem entrance_mem")
tail=old[start:old.index("#print axioms")]
entrance="""
open TransitionNodes
def entrance (i : Fin 256) := enter (record (groupOf i) 0)
def entranceOK (i : Fin 256) := decide (∀ k : Fin 4,
    ((entrance i k).1:ℚ)/2^42 ≤ raw (node i) k - radius (node i) ∧
    raw (node i) k + radius (node i) ≤ ((entrance i k).2:ℚ)/2^42)
"""
mod,t=finite("Entrance",256,32,"import CoarseEulerLinks\n",entrance,"entranceOK","""
open TransitionNodes
theorem entrance_bounds (i : Fin 256) : ∀ k : Fin 4,
    ((entrance i k).1:ℚ)/2^42 ≤ raw (node i) k - radius (node i) ∧
    raw (node i) k + radius (node i) ≤ ((entrance i k).2:ℚ)/2^42 :=
  of_decide_eq_true (entranceAll i)
"""+tail+"#print axioms entrance_mem\n#print axioms chain\n#print axioms steps_record\n")
put("CoarseEulerTables",t)
mods,u=finite("Step",1188,32,"import CoarseEulerArithmetic\nimport CoarseEulerLinkTest\n",
             "def passAt (r : Rec) := stepPass (steps r) (enter r) (tube r) (leave r)\n",
             "passAt","theorem stepPass_all (r : Rec) : stepPass (steps r) (enter r) (tube r) (leave r)=true := stepAll r\n#print axioms stepPass_all\n")
put("CoarseEulerChecked","import CoarseEulerTables\n"+u)
(out.parent/"work/round2g-euler-modules.txt").write_text("\n".join([*mod,"CoarseEulerTables",*mods,"CoarseEulerChecked"]),"ascii")
