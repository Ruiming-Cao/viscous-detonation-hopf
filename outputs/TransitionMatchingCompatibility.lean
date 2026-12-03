import TransitionFlowCompatibility
import MatchingFirstBatchDerivative

noncomputable section
namespace HopfSpec.FrozenMatching
open LeftArc LeftArc.WeightedBatch

/-- The frozen row certificate is independent of the particular local-flow witness. -/
theorem old_center_vector {W : NodeEvolution} (flow : NodeFlow baseField W) (q : Row) :
    |firstTransfer (jump W) q| / (rowWeight q : ℝ) ≤ 22207/100000 := by
  obtain ⟨L,l0,leq⟩ := linear_reference
  have err := BurntQuarterMatrix.matrix_error_of_rate calibrated_rate_mem l0 leq
  have hj := physical_center_jumps flow l0 leq calibrated_rate_mem err
  rw [firstTransfer_eq]
  apply (div_le_iff₀ (by exact_mod_cast rowWeight_pos q)).mpr
  exact (propagated_le hj (fun a b => (entry a b : ℝ)) q).trans
    (raw_rowCost_sharp_le q (rowPass_sound q (all_frozen_rows_pass q)))

theorem old_center_on {W : NodeEvolution} (flow : NodeFlow baseField W) (q : Row) :
    |weightedJumps W firstCenters q| / (rowWeight q : ℝ) ≤ 22207/100000 := by
  simpa only [weightedJumps,firstJumps_at_centers] using old_center_vector flow q

/-- One evolution supports the entire old first-batch estimates and the larger
    quarter-time entrance domain used for the transition nodes. -/
theorem common_first_bounds :
    ∃ W : NodeEvolution, NodeFlow baseField W ∧ TransitionQuarter.QuarterFlow W ∧
      (∀ q : Row, |weightedJumps W firstCenters q| / (rowWeight q : ℝ) ≤ 22207/100000) ∧
      ∀ p : NodeArray, inFirstBoxes p →
        HasFDerivAt (weightedJumps W) (firstTransfer.comp (firstJacobian W p)) p ∧
        ∀ h : NodeArray, unitDirections h → ∀ q : Row,
          |fderiv ℝ (weightedJumps W) p h q-firstTransfer (trialAction h) q| /
            (rowWeight q : ℝ) ≤ 673/100000 := by
  obtain ⟨W,hUnit,hQuarter⟩ := TransitionQuarter.exists_common_flow
  exact ⟨W,hUnit,hQuarter,old_center_on hUnit,fun _ hp => first_batch_derivative hUnit hp⟩

#print axioms old_center_vector
#print axioms common_first_bounds
end HopfSpec.FrozenMatching
