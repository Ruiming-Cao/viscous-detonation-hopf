import Round2pLeftNode
import Round2oLeftCenterBudget

noncomputable section
namespace HopfSpec.LeftFrame
open Set Metric FrozenMatching MixedReport
open private two_rows in left_center_weighted

/-- Weighted estimate valid for any two points of the whole closed unit ball. -/
theorem left_correction_weighted_diff {b X} (fr : Frame b X) {z y : RowArray}
    (hz : z∈closedBall 0 1) (hy : y∈closedBall 0 1) (k : Fin 2708) :
    leftWeighted k (leftCorrectionDiff b X z y) ≤ (142/10^8)*‖z-y‖ := by
  refine (two_rows k (left_correction_diff fr hz hy 0) (left_correction_diff fr hz hy 1)).trans ?_
  norm_num [leftDiffCap]
  ring_nf
  rfl

#print axioms left_correction_weighted_diff
end HopfSpec.LeftFrame
