import MatchingVariationAction
import MatchingGainChecked
import MatchingFrozenFirstBatch

noncomputable section
namespace HopfSpec.FrozenMatching
open LeftArc LeftArc.WeightedBatch

/-- The first 353 centers suffice to evaluate the selected jump rows. -/
def firstCenters (j : Fin 677) : ProfilePoint :=
  if h : j.val < 353 then LeftArcNodes.corrected ⟨j.val,h⟩ else 0

private theorem at_source (i : Fin 352) :
    firstCenters (nodeIndex i) = LeftArcNodes.corrected i.castSucc := by
  have hi : i.val < 353 := by omega
  unfold firstCenters nodeIndex
  rw [dif_pos hi]
  exact congrArg LeftArcNodes.corrected (Fin.ext rfl)

private theorem at_target (i : Fin 352) :
    firstCenters (nextIndex i) = LeftArcNodes.corrected i.succ := by
  have hj : i.val+1 < 353 := by omega
  unfold firstCenters nextIndex
  rw [dif_pos hj]
  exact congrArg LeftArcNodes.corrected (Fin.ext rfl)

theorem firstCenters_in_boxes : inFirstBoxes firstCenters := by
  intro i
  rw [at_source,sub_self,norm_zero]
  exact (Rat.cast_pos.mpr (nodeWeight_pos (nodeIndex i))).le

theorem firstJumps_at_centers (U : NodeEvolution) :
    firstJumps U firstCenters = jump U := by
  funext i k
  simp only [firstJumps,at_source,at_target,Pi.sub_apply,jump]

theorem first_batch_derivative {U : NodeEvolution} (flow : NodeFlow baseField U)
    {p : NodeArray} (hp : inFirstBoxes p) :
    HasFDerivAt (weightedJumps U) (firstTransfer.comp (firstJacobian U p)) p ∧
    ∀ h : NodeArray, unitDirections h → ∀ q : Row,
      |fderiv ℝ (weightedJumps U) p h q-firstTransfer (trialAction h) q| /
        (rowWeight q : ℝ) ≤ 673/100000 :=
  ⟨weightedJumps_hasFDerivAt flow hp,fun _ hh q =>
    first_variation_of_gain flow hp hh q (gainPass_sound q (gain_checked q))⟩

/-- The center residual and whole-box derivative estimates concern the same map and flow. -/
theorem frozen_first_batch_center_and_derivative :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧
      (∀ q : Row, |weightedJumps U firstCenters q| / (rowWeight q : ℝ) ≤ 22207/100000) ∧
      ∀ p : NodeArray, inFirstBoxes p →
        HasFDerivAt (weightedJumps U) (firstTransfer.comp (firstJacobian U p)) p ∧
        ∀ h : NodeArray, unitDirections h → ∀ q : Row,
          |fderiv ℝ (weightedJumps U) p h q-firstTransfer (trialAction h) q| /
            (rowWeight q : ℝ) ≤ 673/100000 := by
  obtain ⟨U,flow,center⟩ := frozen_first_batch
  refine ⟨U,flow,fun q => ?_,fun _ hp => first_batch_derivative flow hp⟩
  simpa only [weightedJumps,firstJumps_at_centers,firstTransfer_eq] using center q

#print axioms firstCenters_in_boxes
#print axioms firstJumps_at_centers
#print axioms first_batch_derivative
#print axioms frozen_first_batch_center_and_derivative
end HopfSpec.FrozenMatching
