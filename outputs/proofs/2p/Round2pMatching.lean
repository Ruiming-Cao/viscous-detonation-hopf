import Round2pCenter
import Round2pLeftIncrement
import Round2pLeftSmooth

noncomputable section
namespace HopfSpec.MixedReport
open LeftFrame LeftArc.WeightedBatch Metric

private theorem injectLeft_sub (u v : CutoffPoint) :
    injectLeft (u-v) = injectLeft u-injectLeft v := by
  ext q
  simp only [injectLeft,Pi.add_apply,Pi.sub_apply,Pi.single_apply]
  split_ifs <;> abel

theorem norm_left_increment {b X} (fr : Frame b X) {x y : RowArray}
    (hx : x ∈ closedBall 0 1) (hy : y ∈ closedBall 0 1) :
    ‖frozenMap (injectLeft (leftCorrectionDiff b X y x))‖ ≤ (142/10^8)*‖y-x‖ := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro q
  rw [Real.norm_eq_abs]
  exact (abs_frozen_left _ q).trans (left_correction_weighted_diff fr hy hx q)

/-- Only the four linear left coefficients per row remain in the trial update.
The nonlinear left center and its increment are included in the numerical allowance. -/
theorem matching_of_jump_bounds {n : ℕ} (test : PhysicalClosureTest n)
    {b X} (fr : Frame b X) (H : SegmentEndpoints)
    (segments : ∀ z ∈ ball (0:RowArray) 1, ∀ i : Fin 676,
      DifferentiableAt ℝ (H i) (nodes z i.castSucc))
    {B k : ℝ} (hk : 0 ≤ k) (jump : ‖jumpRemainder H 0 n‖ ≤ B)
    (room : B+k < 409927979/10^9)
    (step : ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖(y-x)-scaledTrial n (y-x)-scaledBoundaryTrial (y-x)-
        frozenMap (injectLeft (frozenLeft (nodes y 0-nodes x 0)))-
        (jumpRemainder H y n-jumpRemainder H x n)‖ ≤ k*‖y-x‖) :
    ∃ z ∈ ball (0:RowArray) 1, systemConditions b X H z ∧
      Function.Bijective (fderiv ℝ (systemResidual b X H) z) ∧
      ∀ y ∈ closedBall (0:RowArray) 1, systemConditions b X H y → y=z := by
  apply system_matching_of_jump_center test fr H
    (fun z hz => differentiableAt_graphAndJumps (left_graph_differentiable_open fr hz)
      (segments z hz)) (k:=k+142/10^8)
    (by positivity) jump (by linarith only [room])
  dsimp only
  intro x hx y hy
  let d := y-x
  let a := d-scaledTrial n d-scaledBoundaryTrial d-
    frozenMap (injectLeft (frozenLeft (nodes y 0-nodes x 0)))-
    (jumpRemainder H y n-jumpRemainder H x n)
  have ha : ‖a‖ ≤ k*‖d‖ := step x hx y hy
  have eqn : d-scaledTrial n d-scaledBoundaryTrial d-
      ((frozenMap (graphAndJumps b X H y)-scaledJumps n y)-
       (frozenMap (graphAndJumps b X H x)-scaledJumps n x)) =
      a-frozenMap (injectLeft (leftCorrectionDiff b X y x)) := by
    simp only [a,jumpRemainder,leftCorrectionDiff,injectLeft_sub,map_sub,graphAndJumps_split,map_add]
    abel
  rw [eqn,add_mul]
  exact (norm_sub_le _ _).trans (add_le_add ha (norm_left_increment fr hx hy))

#print axioms norm_left_increment
#print axioms matching_of_jump_bounds
end HopfSpec.MixedReport
