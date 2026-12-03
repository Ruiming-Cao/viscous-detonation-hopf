import LeftArcCalibrated

noncomputable section
open Set
namespace HopfSpec.RateAudit
open RatePrimitive RateVolume RatePrimitiveData RateEndpoints
open private dW dH W_deriv at_scaled from RatePrimitiveComparison
open private horner horner_sound from RateEndpointValue
open private endpoint_value from LeftArcCalibrated

private theorem point_error_sharp {t : ℝ} (ht : t ∈ Icc (-1:ℝ) 1) :
    |dW t-Real.exp (leftParam/H t)*Zt' t/Zt t| ≤ 24/10^20 := by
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

private theorem comparison_sharp :
    |(W (scaledParam 1)-W (scaledParam (1/2)))-10*rate leftParam| ≤ 48/10^20 := by
  obtain ⟨low,ord,high⟩ := scaled_order_bounds
  have image {t : ℝ} (ht : t ∈ Icc (scaledParam 1) (scaledParam (1/2))) :
      ∃ z ∈ Icc (1/2:ℝ) 1, scaledParam z = t := by
    have hc : Continuous scaledParam := by unfold scaledParam zndVolume; fun_prop
    have ht' : t∈uIcc (scaledParam (1/2)) (scaledParam 1) := by rwa [uIcc_of_ge ord]
    simpa only [uIcc_of_le (by norm_num : (1/2:ℝ)≤1)] using
      intermediate_value_uIcc hc.continuousOn ht'
  have domain {t : ℝ} (ht : t ∈ Icc (scaledParam 1) (scaledParam (1/2))) : t ∈ Icc (-1:ℝ) 1 :=
    ⟨low.trans ht.1,ht.2.trans high⟩
  have ee := segment_error (a:=leftParam) (Z:=Zt) (Z':=Zt') (W:=W) (W':=dW) (ε:=24/10^20)
    ord (by
      intro t ht
      obtain ⟨z,hz,rfl⟩ := image ht
      rw [(at_scaled hz).1]; exact ⟨by linarith only [hz.1],hz.2⟩)
    (fun t _ => scaled_fuel_deriv t)
    (fun t ht => W_deriv (by linarith only [(domain_bounds (domain ht)).2.1]))
    (by
      intro t ht
      obtain ⟨z,hz,rfl⟩ := image ht
      have h := point_error_sharp (domain ht)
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


def rateMid : ℚ := 9052960508841271020253/10^21

private def differenceRange : QInterval :=
  ⟨(10*rateMid-1/10^20,10*rateMid+1/10^20), by dsimp; norm_num [rateMid]⟩

set_option maxRecDepth 30000 in
set_option maxHeartbeats 8000000 in
private theorem difference_sharp :
    encloses differenceRange (value 1-value (1/2)) := by
  have a := boxMul_sound expOne_ok (horner_sound tOne_ok coeff)
  have b := boxMul_sound expHalf_ok (horner_sound tHalf_ok coeff)
  exact containedCheck_sound (J:=differenceRange) (by decide +kernel) (boxAdd_sound a (boxNeg_sound b))

theorem calibrated_rate :
    |rate leftParam-(rateMid:ℝ)| ≤ 49/10^21 := by
  have err := abs_le.mp comparison_sharp
  simp only [endpoint_value] at err
  have vals := difference_sharp
  norm_num [encloses,differenceRange,rateMid] at vals
  norm_num [rateMid]
  apply abs_le.mpr
  constructor <;> linarith only [err.1,err.2,vals.1,vals.2]

#print axioms calibrated_rate
end HopfSpec.RateAudit
