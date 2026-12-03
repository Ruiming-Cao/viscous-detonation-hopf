import QuadraticZeroSection
import Round2mMatching

noncomputable section
namespace HopfSpec.MixedReport
open FrozenMatching LeftArc.WeightedBatch TransitionNodes

def boundaryCap (q : Row) : Prop :=
  |entry q 2706| *(4/10^17) + |entry q 2707*(raw 324 2+raw 324 3-1)| ≤ 545/10000*rowWeight q
private instance (q : Row) : Decidable (boundaryCap q) := by unfold boundaryCap; infer_instance

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
theorem boundaryCaps (q : Row) : boundaryCap q := by
  let idx (g : Fin 85) (t : Fin 32) : Row := ⟨(32*g.val+t.val)%2708,Nat.mod_lt _ (by decide)⟩
  have table : ∀ g t, boundaryCap (idx g t) := by intro g; fin_cases g <;> decide +kernel
  let g : Fin 85 := ⟨q.val/32,by have := q.isLt; omega⟩
  let t : Fin 32 := ⟨q.val%32,Nat.mod_lt _ (by decide)⟩
  have e : idx g t = q := Fin.ext (by change (32*(q.val/32)+q.val%32)%2708=q.val
                                      rw [Nat.div_add_mod,Nat.mod_eq_of_lt q.isLt])
  exact e ▸ table g t

#print axioms boundaryCaps
end HopfSpec.MixedReport
