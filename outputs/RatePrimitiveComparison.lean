import RatePrimitiveBound
import RatePrimitiveResidual
import RateVolumeDomain

noncomputable section
open Set
namespace HopfSpec.RatePrimitive
open RateVolume RatePrimitiveData

def W (t : ℝ) := Real.exp (leftParam/H t)*P t
private def dH (t : ℝ) := 36623/250000-2*t/125
private def dW (t : ℝ) :=
  Real.exp (leftParam/H t)*(-(leftParam*dH t)/(H t)^2)*P t+Real.exp (leftParam/H t)*P' t

private theorem H_deriv (t : ℝ) : HasDerivAt H (dH t) t := by
  exact H_hasDeriv t

private theorem W_deriv {t : ℝ} (hh : H t ≠ 0) : HasDerivAt W (dW t) t := by
  have h := (((hasDerivAt_const t leftParam).div (H_deriv t) hh).exp).mul (P_hasDeriv t)
  convert h using 1
  simp only [dW,zero_mul,zero_sub,neg_mul]

private theorem point_error {t : ℝ} (ht : t ∈ Icc (-1:ℝ) 1) :
    |dW t-Real.exp (leftParam/H t)*Zt' t/Zt t| ≤ 1/10^18 := by
  obtain ⟨z,h,ex⟩ := domain_bounds ht
  have hp : 0 < H t := by linarith only [h]
  have zp : 0 < Zt t := by linarith only [z]
  have lower : (1:ℝ)/20 ≤ Zt t*(H t)^2 := by
    have h2 := mul_le_mul h h (by norm_num : (0:ℝ)≤19/50) hp.le
    have h3 := mul_le_mul z h2 (by norm_num : (0:ℝ)≤19/50*(19/50)) zp.le
    nlinarith only [h3]
  have cert := cleared_residual (abs_le.mpr ht)
  unfold dW
  rw [exp_poly_defect hp.ne' zp.ne',abs_div,abs_mul,abs_of_pos (Real.exp_pos _),
    abs_of_pos (mul_pos zp (sq_pos_of_pos hp)),div_le_iff₀ (mul_pos zp (sq_pos_of_pos hp))]
  change |Zt t*(H t)^2*P' t-leftParam*Zt t*dH t*P t-Zt' t*(H t)^2| ≤ 1/10^23 at cert
  have up := mul_le_mul ex cert (abs_nonneg _) (by norm_num : (0:ℝ)≤1200)
  linarith only [up,lower]

private theorem at_scaled {z : ℝ} (hz : z ∈ Icc (1/2:ℝ) 1) :
    Zt (scaledParam z)=z ∧ H (scaledParam z)=zndTemperature z-ignitionTemp := by
  constructor
  · rw [Zt,scaledParam_volume]
    exact fuel_of_volume ⟨by linarith only [hz.1],hz.2⟩
  · rw [H,scaledParam_volume]; rfl

theorem comparison :
    |(W (scaledParam 1)-W (scaledParam (1/2)))-10*rate leftParam| ≤ 1/10^16 := by
  obtain ⟨low,ord,high⟩ := scaled_order_bounds
  have image {t : ℝ} (ht : t ∈ Icc (scaledParam 1) (scaledParam (1/2))) :
      ∃ z ∈ Icc (1/2:ℝ) 1, scaledParam z = t := by
    have hc : Continuous scaledParam := by unfold scaledParam zndVolume; fun_prop
    have ht' : t∈uIcc (scaledParam (1/2)) (scaledParam 1) := by rwa [uIcc_of_ge ord]
    simpa only [uIcc_of_le (by norm_num : (1/2:ℝ)≤1)] using
      intermediate_value_uIcc hc.continuousOn ht'
  have domain {t : ℝ} (ht : t ∈ Icc (scaledParam 1) (scaledParam (1/2))) : t ∈ Icc (-1:ℝ) 1 :=
    ⟨low.trans ht.1,ht.2.trans high⟩
  have ee := segment_error (a:=leftParam) (Z:=Zt) (Z':=Zt') (W:=W) (W':=dW) (ε:=1/10^18)
    ord (by
      intro t ht
      obtain ⟨z,hz,rfl⟩ := image ht
      rw [(at_scaled hz).1]; exact ⟨by linarith only [hz.1],hz.2⟩)
    (fun t _ => scaled_fuel_deriv t)
    (fun t ht => W_deriv (by linarith only [(domain_bounds (domain ht)).2.1]))
    (by
      intro t ht
      obtain ⟨z,hz,rfl⟩ := image ht
      have h := point_error (domain ht)
      obtain ⟨zf,tf⟩ := at_scaled hz
      rw [zf,tf] at h; rw [zf]
      have hot := strongBranch_hot (z:=z) ⟨by linarith only [hz.1],hz.2⟩
      simpa [ignition,hot,neg_div,Real.exp_neg,div_eq_mul_inv,mul_comm,mul_assoc,mul_left_comm]
        using h)
  have ends := exact_endpoints (a:=leftParam) (Z:=Zt) (at_scaled (z:=1/2) (by constructor <;> norm_num)).1
    (at_scaled (z:=1) (by constructor <;> norm_num)).1
  change benchmarkClock leftParam Zt (scaledParam 1)-benchmarkClock leftParam Zt (scaledParam (1/2))=_ at ends
  rw [ends] at ee
  linarith only [ee,low,high]

#print axioms comparison
end HopfSpec.RatePrimitive

