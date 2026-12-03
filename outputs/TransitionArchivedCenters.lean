import TransitionNodes
import MatchingVariationAction

noncomputable section
namespace HopfSpec.TransitionMatching
open FrozenMatching LeftArc.WeightedBatch

/-- All 677 nodes, with the shared endpoint identified by its frozen coordinates. -/
def archivedCenters (j : Fin 677) : ProfilePoint :=
  if h : j.val<352 then LeftArcNodes.corrected ⟨j.val,by omega⟩
  else TransitionNodes.center ⟨j.val-352,by omega⟩

theorem archived_old (n : Fin 353) :
    archivedCenters ⟨n.val,by omega⟩ = LeftArcNodes.corrected n := by
  by_cases h : n.val<352
  · unfold archivedCenters
    rw [dif_pos h]
  · have eqn : n=Fin.last 352 := Fin.ext (by change n.val=352; omega)
    subst n
    unfold archivedCenters
    simp only [Fin.val_last,lt_self_iff_false,dif_neg,not_false_eq_true,Nat.sub_self]
    exact TransitionNodes.first_center

theorem archived_new (n : Fin 325) :
    archivedCenters (TransitionNodes.globalNode n)=TransitionNodes.center n := by
  unfold archivedCenters TransitionNodes.globalNode
  rw [dif_neg (by omega : ¬(352+n.val<352))]
  exact congrArg TransitionNodes.center (Fin.ext (Nat.add_sub_cancel_left 352 n.val))

theorem archived_first_boxes : inFirstBoxes archivedCenters := by
  intro i
  rw [show archivedCenters (nodeIndex i)=LeftArcNodes.corrected i.castSucc from archived_old i.castSucc,
    sub_self,norm_zero]
  exact (Rat.cast_pos.mpr (nodeWeight_pos _)).le

/-- The first newly excluded center for the old small-ball theorem is global node 353. -/
theorem crosses_old_entry :
    ‖TransitionNodes.center 0‖ ≤ 2/10^13 ∧
    2/10^13 < ‖TransitionNodes.center 1‖ := by
  simp only [TransitionNodes.center_norm]
  have a : TransitionNodes.raw 0 2 ≤ (2:ℚ)/10^13 := by decide +kernel
  have b : (2:ℚ)/10^13 < TransitionNodes.raw 1 2 := by decide +kernel
  simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat] using
    And.intro ((Rat.cast_le (K:=ℝ)).mpr a) ((Rat.cast_lt (K:=ℝ)).mpr b)

theorem archived_jumps (U : NodeEvolution) : firstJumps U archivedCenters = jump U := by
  have h1 (i : Fin 352) : archivedCenters (nodeIndex i)=_ := archived_old i.castSucc
  have h2 (i : Fin 352) : archivedCenters (nextIndex i)=_ := archived_old i.succ
  funext i k
  simp only [firstJumps,h1,h2,Pi.sub_apply,jump]

#print axioms archived_new
#print axioms crosses_old_entry
#print axioms archived_jumps
end HopfSpec.TransitionMatching
