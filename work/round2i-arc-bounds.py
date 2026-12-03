"""Generate independently checkable concrete endpoint, entrance and tube claims."""
from pathlib import Path
w=Path(__file__).resolve().parent;out=w.parent/"outputs"
def write(name,s):
    f=out/(name+".lean")
    if not f.exists() or f.read_text("utf8")!=s:f.write_text(s,encoding="utf8")
pre="namespace HopfSpec.Round2iArc\nopen Round2hTaylor Round2iChain\nset_option maxRecDepth 32768\nset_option maxHeartbeats 0\n"
end="end HopfSpec.Round2iArc\n"
write("Round2iArcBoundCore","import Round2iArcData\nimport Round2iChain\n"+pre+"""
local instance : DecidableEq QInterval := fun x y =>
  decidable_of_iff (x.toProd=y.toProd) NonemptyInterval.toProd_injective.eq_iff
def Bound (s : Fin 32) : Prop :=
  (∀ k : Fin 4, inlet (table s 0) k=state s 0 k) ∧
  (∀ j k : Fin 4, inlet (dir s 0 j) k=columns s 0 j k) ∧
  strictJetCheck (table s 0) (table s 1) (dir s 0) (dir s 1)=true ∧
  endCheck (table s 0) (table s 1) (state s 3) 17=true ∧
  (∀ j : Fin 4, endCheck (dir s 0 j) (dir s 1 j) (columns s 3 j) 17=true)
instance (s : Fin 32) : Decidable (Bound s) := by unfold Bound; infer_instance
"""+end)
parts=[]
for i in range(8):
    name=f"Round2iArcBoundPart{i}";parts.append(name)
    t="import Round2iArcBoundCore\n"+pre
    for s in range(i*4,i*4+4):
        t+=f"theorem bound{s} : Bound {s} := by decide +kernel\n"
    write(name,t+end)
t="".join(f"import {n}\n" for n in parts)+pre+"theorem all_bounds (s : Fin 32) : Bound s := by\n  fin_cases s\n"
t+="".join(f"  · exact bound{s}\n" for s in range(32))+"""
theorem inlet_state (s : Fin 32) : inlet (table s 0)=state s 0 := funext (all_bounds s).1
theorem inlet_columns (s : Fin 32) (j : Fin 4) : inlet (dir s 0 j)=columns s 0 j :=
  funext ((all_bounds s).2.1 j)
theorem strict (s : Fin 32) : strictJetCheck (table s 0) (table s 1) (dir s 0) (dir s 1)=true :=
  (all_bounds s).2.2.1
theorem end_state (s : Fin 32) : endCheck (table s 0) (table s 1) (state s 3) 17=true :=
  (all_bounds s).2.2.2.1
theorem end_columns (s : Fin 32) (j : Fin 4) : endCheck (dir s 0 j) (dir s 1 j) (columns s 3 j) 17=true :=
  (all_bounds s).2.2.2.2 j
#print axioms inlet_state
#print axioms inlet_columns
#print axioms strict
#print axioms end_state
#print axioms end_columns
"""
write("Round2iArcBounds",t+end)
