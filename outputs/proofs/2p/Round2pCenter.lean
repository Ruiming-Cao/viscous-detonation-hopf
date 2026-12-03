import Round2pSplit
import Round2oLeftCenterBudget

noncomputable section
namespace HopfSpec.MixedReport
open LeftFrame FrozenMatching LeftArc.WeightedBatch Metric
open private reserved from Round2nSystem

theorem abs_frozen_left (v : CutoffPoint) (q : Row) :
    |frozenMap (injectLeft v) q| ≤ leftWeighted q v := by
  rw [frozenMap_injectLeft,abs_div,abs_of_pos ((Rat.cast_pos (K:=ℝ)).mpr (rowWeight_pos q))]
  exact div_le_div_of_nonneg_right (abs_add_le _ _) ((Rat.cast_pos (K:=ℝ)).mpr (rowWeight_pos q)).le

theorem norm_left_center {b X} (fr : Frame b X) :
    ‖frozenMap (injectLeft (graphRows b X frozenLeft (nodes 0 0)))‖ ≤ 70601/10^9 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 70601/10^9)).mpr
  intro q
  rw [Real.norm_eq_abs]
  exact (abs_frozen_left _ q).trans (left_center_weighted fr q)

theorem system_center_from_jumps {b X} (fr : Frame b X) (H : SegmentEndpoints) :
    ‖systemRemainder b X H 0‖ ≤ 70601/10^9 + ‖jumpRemainder H 0‖ := by
  rw [systemRemainder_split]
  exact (norm_add_le _ _).trans (add_le_add_right (norm_left_center fr) _)

theorem system_matching_of_jump_center {n : ℕ} (test : PhysicalClosureTest n)
    {b X} (fr : Frame b X) (H : SegmentEndpoints)
    (df : ∀ z ∈ ball (0:RowArray) 1, DifferentiableAt ℝ (graphAndJumps b X H) z)
    {B k : ℝ} (hk : 0≤k) (jump : ‖jumpRemainder H 0 n‖≤B)
    (room : B+k < 409929399/10^9)
    (rest : let R := fun z => frozenMap (graphAndJumps b X H z) - scaledJumps n z
      ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
        ‖(y-x)-scaledTrial n (y-x)-scaledBoundaryTrial (y-x)-(R y-R x)‖ ≤ k*‖y-x‖) :
    ∃ z ∈ ball (0:RowArray) 1, systemConditions b X H z ∧
      Function.Bijective (fderiv ℝ (systemResidual b X H) z) ∧
      ∀ y ∈ closedBall (0:RowArray) 1, systemConditions b X H y → y=z := by
  let R := fun z => frozenMap (graphAndJumps b X H z) - scaledJumps n z
  have center : ‖R 0‖ ≤ 70601/10^9 + B := by
    dsimp only [R]
    rw [graphAndJumps_split,map_add,add_sub_assoc]
    exact (norm_add_le _ _).trans (add_le_add (norm_left_center fr) jump)
  obtain ⟨_,⟨z,hz,zero,_,_,uniq⟩,jac⟩ := test (graphAndJumps b X H) R (reserved b X H)
    (fun z _ => by dsimp only [R]; abel) df hk center (by linarith only [room]) rest
  exact ⟨z,hz,(system_zero_iff b X H z).mp zero,jac z hz,fun y hy c =>
    uniq y hy ((system_zero_iff b X H y).mpr c)⟩

#print axioms norm_left_center
#print axioms system_center_from_jumps
#print axioms system_matching_of_jump_center
end HopfSpec.MixedReport
