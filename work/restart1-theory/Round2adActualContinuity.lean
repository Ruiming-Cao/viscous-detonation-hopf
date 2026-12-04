import Round2adStrictPaths
import Restart1ActualForcing

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.FrozenGreen

theorem frozen_selected_strict {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {p : CutoffPoint} (hp : 2*‖p‖<burntRadius/2) :
    ∃ D : (ℝ × CutoffPoint) →L[ℝ] Curves, HasStrictFDerivAt (selected b) D (leftParam,p) := by
  obtain ⟨N,ds,eqN⟩ := ParamPerron.actual_forcing hm
  apply strict_of_forcing hm hp N ds
  filter_upwards [eqN] with a eq u hu
  exact eq u ((BoundedContinuousFunction.norm_le (by norm_num [burntRadius])).mpr
    (fun t=>mem_closedBall_zero_iff.mp (hu t)))

theorem selected_continuous {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {p : CutoffPoint} (hp : 2*‖p‖<burntRadius/2) : ContinuousAt (selected b) (leftParam,p) :=
  (frozen_selected_strict hm hp).choose_spec.continuousAt

#print axioms frozen_selected_strict
#print axioms selected_continuous
end HopfSpec.FrozenGreen
