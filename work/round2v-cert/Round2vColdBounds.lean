import Round2vColdEncoded
import Round2vColdRows
noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Cold

theorem shift_bound {x : ProfilePoint} (hx : x∈box) (h : ProfilePoint) :
    ‖fderiv ℝ F x h+(20:ℝ) • h‖ ≤ 20*‖h‖ := by
  simpa only [Nat.cast_ofNat, ←Nat.cast_smul_eq_nsmul ℝ] using Calc.shifted_bound hx h

theorem jac_lip {x y : ProfilePoint} (hx : x∈box) (hy : y∈box) (h : ProfilePoint) :
    ‖fderiv ℝ F x h-fderiv ℝ F y h‖≤100*‖x-y‖*‖h‖ := Calc.jacobian_lip hx hy h

theorem shift_lip {x y : ProfilePoint} (hx : x∈box) (hy : y∈box) :
    ‖(F x-F y)+(20:ℝ) • (x-y)‖ ≤ 20*‖x-y‖ := by
  let G (z : ProfilePoint) := F z + (20:ℝ) • z
  have dg (z : ProfilePoint) : HasFDerivAt G
      (fderiv ℝ F z+(20:ℝ) • (ContinuousLinearMap.id ℝ ProfilePoint)) z :=
    ((Calc.smooth z).hasFDerivAt).add ((hasFDerivAt_id z).const_smul (20:ℝ))
  have lip : LipschitzOnWith 20 G box := (convex_Icc lo hi).lipschitzOnWith_of_nnnorm_fderiv_le
    (fun z _ => (dg z).differentiableAt) (fun z hz => NNReal.coe_le_coe.mp (by
      rw [(dg z).fderiv]
      exact ContinuousLinearMap.opNorm_le_bound _ (by norm_num) (shift_bound hz)))
  have he : (F x-F y)+(20:ℝ) • (x-y) = G x-G y := by
    dsimp only [G]; rw [smul_sub]; abel
  rw [he]
  exact lip.dist_le_mul x hx y hy
end HopfSpec.VolumeFlow.Cold
