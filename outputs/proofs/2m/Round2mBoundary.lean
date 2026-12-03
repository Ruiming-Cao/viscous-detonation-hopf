import Round2mBoundaryCaps
noncomputable section
namespace HopfSpec.MixedReport
open FrozenMatching LeftArc.WeightedBatch TransitionNodes

def coldError (x : ProfilePoint) := x 2+x 3-1
def boundaryRows (p : NodeArray) (q : Row) : ℝ :=
  (entry q 2706 : ℝ)*QuadraticZeroSection.phaseResidual (p 672) + (entry q 2707 : ℝ)*coldError (p 676)
def boundaryTrial (v : NodeArray) (q : Row) : ℝ :=
  (entry q 2706 : ℝ)*v 672 0 + (entry q 2707 : ℝ)*(v 676 2+v 676 3)

theorem boundary_increment (x y : NodeArray) (q : Row) :
    boundaryRows y q-boundaryRows x q=boundaryTrial (y-x) q := by
  unfold boundaryRows boundaryTrial coldError QuadraticZeroSection.phaseResidual
  simp only [Pi.add_apply,Pi.sub_apply]
  ring

theorem boundary_center (q : Row) :
    |boundaryRows TransitionMatching.archivedCenters q| / (rowWeight q:ℝ) ≤ 545/10000 := by
  have hp : TransitionMatching.archivedCenters 672 = center 320 := TransitionMatching.archived_new 320
  have ht : TransitionMatching.archivedCenters 676 = center 324 := TransitionMatching.archived_new 324
  have ph := QuadraticZeroSection.end_center_phase
  have ep : |QuadraticZeroSection.phaseResidual (center 320)| ≤ 4/10^17 := abs_le.mpr
    ⟨ph.1.le,by linarith only [ph.2]⟩
  have bound := (Rat.cast_le (K:=ℝ)).mpr (show _ ≤ _ from (boundaryCaps q : boundaryCap q))
  push_cast at bound
  apply (div_le_iff₀ ((Rat.cast_pos (K:=ℝ)).mpr (rowWeight_pos q))).mpr
  rw [boundaryRows,hp,ht]
  apply (abs_add_le ..).trans
  rw [abs_mul (entry q 2706 : ℝ)]
  exact (add_le_add_right (mul_le_mul_of_nonneg_left ep (abs_nonneg _)) _).trans bound

#print axioms boundary_center
#print axioms boundary_increment
end HopfSpec.MixedReport
