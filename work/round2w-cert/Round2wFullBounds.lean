import Round2wWideCold
import Round2wChemicalWindow
noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Warm

private theorem jac (x h : ProfilePoint) :
    fderiv ℝ G x h = fderiv ℝ Cold.F x h + fderiv ℝ chem x h := by
  exact DFunLike.congr_fun (((Cold.F_smooth.differentiable (by simp) x).hasFDerivAt.add
    ((chem_smooth.differentiable (by simp) x).hasFDerivAt)).fderiv) h

theorem shifted_bound {x : ProfilePoint} (hx : x∈window) (h : ProfilePoint) :
    ‖fderiv ℝ G x h+(20:ℝ) • h‖≤29*‖h‖ := by
  rw [jac,add_right_comm]
  exact (norm_add_le ..).trans (by linarith only [WideCold.shift_bound hx h,chem_deriv_bound hx h])

theorem jacobian_diff {x y : ProfilePoint} (hx : x∈window) (hy : y∈window) (h : ProfilePoint) :
    ‖fderiv ℝ G x h-fderiv ℝ G y h‖≤125*‖x-y‖*‖h‖ := by
  rw [jac,jac,add_sub_add_comm]
  exact (norm_add_le ..).trans (by linarith only [WideCold.jac_lip hx hy h,chem_deriv_diff hx hy h])
end HopfSpec.VolumeFlow.Warm
