import Round2pMatching
import Round2pFour
import Round2pSegmentRegular
import Round2pToZero

noncomputable section
namespace HopfSpec.MixedReport
open LeftFrame LeftArc.WeightedBatch PhysicalMatching Metric

theorem matching_from_last_four
    (reports : ∀ j : Fin 164,
      centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j))
    {b X} (fr : Frame b X) (H : SegmentEndpoints)
    (head : ∀ i : Fin 676, i.val < 672 → H i = endpoint)
    (tail : ∀ z ∈ ball (0:RowArray) 1, ∀ i : Fin 676, 672 ≤ i.val →
      DifferentiableAt ℝ (H i) (nodes z i.castSucc))
    {B k : ℝ} (hk : 0 ≤ k) (center : ‖fourJumpAction H (nodes 0)‖ ≤ B)
    (room : B+k < 409927979/10^9)
    (step : ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖(y-x)-scaledTrial 208 (y-x)-scaledBoundaryTrial (y-x)-
        frozenMap (injectLeft (frozenLeft (nodes y 0-nodes x 0)))-
        (fourJumpAction H (nodes y)-fourJumpAction H (nodes x))‖ ≤ k*‖y-x‖) :
    ∃ z ∈ ball (0:RowArray) 1, systemConditions b X H z ∧
      Function.Bijective (fderiv ℝ (systemResidual b X H) z) ∧
      ∀ y ∈ closedBall (0:RowArray) 1, systemConditions b X H y → y=z := by
  have four (z : RowArray) : jumpRemainder H z 208 = fourJumpAction H (nodes z) := by
    funext q
    exact jumpRemainder_four H z (fun i hi => congrFun (head i hi) _) q
  exact matching_of_jump_bounds (physical_closure_to_zero reports) fr H
    (segments_regular_of_last_four H head tail) hk (four 0 ▸ center) room
    (fun x hx y hy => by rw [four x,four y]; exact step x hx y hy)

#print axioms matching_from_last_four
end HopfSpec.MixedReport
