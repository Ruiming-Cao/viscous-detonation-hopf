import Round2mRegular
import Round2mBoundary

noncomputable section
namespace HopfSpec.MixedReport
open FrozenMatching PhysicalMatching Metric

def scaledBoundary (z : RowArray) : RowArray :=
  fun q => boundaryRows (nodes z) q / (rowWeight q : ℝ)

def scaledBoundaryTrial (z : RowArray) : RowArray :=
  fun q => boundaryTrial (displacement z) q / (rowWeight q : ℝ)

theorem scaled_boundary_center : ‖scaledBoundary 0‖ ≤ 545/10000 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 545/10000)).mpr
  have z : nodes 0 = TransitionMatching.archivedCenters := by ext i k; simp [nodes,displacement]
  intro q
  simpa only [scaledBoundary,z,Real.norm_eq_abs,abs_div,
    abs_of_pos ((Rat.cast_pos (K:=ℝ)).mpr (rowWeight_pos q))] using boundary_center q

theorem scaled_boundary_increment (x y : RowArray) :
    scaledBoundary y - scaledBoundary x = scaledBoundaryTrial (y-x) := by
  have diff : nodes y - nodes x = displacement (y-x) := by
    ext i k; simp [nodes,displacement,mul_sub]
  ext q
  simp only [scaledBoundary,scaledBoundaryTrial,Pi.sub_apply,←sub_div, boundary_increment,diff]

/-- Matching test with the phase and fresh rows accounted for on the entire node box. -/
theorem regular_with_boundary {n : ℕ} (hc : ∀ i, activeArc n i → centerAt i)
    (hd : ∀ i, activeArc n i → derivativeAt i)
    (F R : RowArray → RowArray) (A : RowArray →L[ℝ] RowArray)
    (factor : ∀ z ∈ closedBall (0:RowArray) 1,
      A (F z) = scaledJumps n z + (scaledBoundary z + R z))
    (df : ∀ z ∈ ball (0:RowArray) 1, DifferentiableAt ℝ F z)
    {b k : ℝ} (hk : 0 ≤ k) (center : ‖R 0‖ ≤ b) (room : b+k < 41/100)
    (rest : ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖(y-x) - scaledTrial n (y-x) - scaledBoundaryTrial (y-x) - (R y-R x)‖ ≤ k*‖y-x‖) :
    Function.Bijective A ∧
    (∃ z ∈ ball (0:RowArray) 1, F z = 0 ∧
      ∀ y ∈ closedBall (0:RowArray) 1, F y = 0 → y = z) ∧
    ∀ z ∈ ball (0:RowArray) 1, Function.Bijective (fderiv ℝ F z) := by
  apply regular_matching_of_remainder hc hd F (fun z => scaledBoundary z + R z) A factor df hk
    ((norm_add_le ..).trans (add_le_add scaled_boundary_center center)) (by linarith only [room])
  intro x hx y hy
  rw [show (scaledBoundary y + R y) - (scaledBoundary x + R x) =
    (scaledBoundary y-scaledBoundary x) + (R y-R x) by abel,
    scaled_boundary_increment,←sub_sub]
  exact rest x hx y hy

#print axioms regular_with_boundary
end HopfSpec.MixedReport
