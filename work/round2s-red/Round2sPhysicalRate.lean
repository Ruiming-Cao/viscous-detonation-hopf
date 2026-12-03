import Round2sRate
import Mathlib.Analysis.ODE.Gronwall

noncomputable section
namespace HopfSpec.RateAudit
open private velocitySlope energySlope fuelSlope from HopfSpec.ProfileFlow

private theorem exp_lower : (18000:ℝ) ≤ Real.exp (49/5) :=
  (expCheck_sound (I:=NonemptyInterval.pure (49/5))
    (J:=⟨(18000,18100),by decide⟩) (m:=20) (n:=14) (by decide +kernel)
    (x:=(49/5:ℝ)) ⟨by norm_num,by norm_num⟩).1

theorem sharp_ignition {e : ℝ} (he : e ≤ 8/25) :
    0 ≤ ignition leftParam e ∧ ignition leftParam e ≤ 1/18000 := by
  unfold ignition
  split_ifs with hot
  · refine ⟨(Real.exp_pos _).le,?_⟩
    have neg : -leftParam/(e-ignitionTemp) ≤ -(49/5) := by
      apply (div_le_iff₀ (sub_pos.mpr hot)).mpr
      norm_num [leftParam,ignitionTemp] at *; linarith
    apply (Real.exp_le_exp.mpr neg).trans
    rw [Real.exp_neg,one_div]
    exact (inv_le_inv₀ (Real.exp_pos _) (by norm_num : (0:ℝ)<18000)).mpr exp_lower
  · norm_num

def midProfileField (w : ProfilePoint) : ProfilePoint :=
  ![-velocitySlope w, energySlope w, fuelSlope w,
    (rateMid:ℝ)*ignition leftParam (w 1)*w 2 - fuelSlope w]

theorem physical_rate_difference (w : ProfilePoint) :
    profileField leftParam w-midProfileField w =
      ![0,0,0,(rate leftParam-(rateMid:ℝ))*ignition leftParam (w 1)*w 2] := by
  have h : internal (liftProfilePoint w) = w 1 := by
    change w 1 + (1-w 0)^2/2 - (1-w 0)^2/2 = w 1; ring
  have z : liftProfilePoint w 3 = w 2 := rfl
  funext i
  fin_cases i <;> simp [profileField,midProfileField,consumption,h,z]
  ring

theorem physical_rate_error {w : ProfilePoint} (he : w 1 ≤ 8/25) (hz : |w 2| ≤ 103/100) :
    ‖profileField leftParam w-midProfileField w‖ ≤ 4/10^24 := by
  rw [physical_rate_difference]
  apply (pi_norm_le_iff_of_nonneg (by positivity : (0:ℝ)≤4/10^24)).mpr
  intro k
  fin_cases k <;> simp [Real.norm_eq_abs] <;> try positivity
  obtain ⟨lo,hi⟩ := sharp_ignition he
  rw [abs_of_nonneg lo]
  calc
    _ ≤ (49/10^21)*(1/18000)*(103/100) :=
      mul_le_mul (mul_le_mul calibrated_rate hi lo (by positivity)) hz (abs_nonneg _) (by positivity)
    _ ≤ (4:ℝ)/10^24 := by norm_num

theorem exp_sixteen : Real.exp 16 ≤ 10^7 := by
  have h := (expCheck_sound (I:=NonemptyInterval.pure 16)
    (J:=⟨(0,10000000),by decide⟩) (m:=32) (n:=10) (by decide +kernel)
    (x:=(16:ℝ)) ⟨by norm_num,by norm_num⟩).2
  exact h.trans (by norm_num)

theorem gronwall_quarter {t δ ε : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1/4)
    (hd : δ ≤ 1/10^50) (he : ε ≤ 5/10^24) :
    gronwallBound δ 64 ε t ≤ 9/10^19 := by
  have et := (Real.exp_le_exp.mpr (show 64*t ≤ 16 by linarith only [ht'])).trans exp_sixteen
  have pos : 0 ≤ Real.exp (64*t)-1 := sub_nonneg.mpr (Real.one_le_exp (by positivity))
  have e1 := mul_le_mul hd et (Real.exp_pos _).le (by norm_num : (0:ℝ)≤1/10^50)
  have e2 := mul_le_mul (div_le_div_of_nonneg_right he (by norm_num : (0:ℝ)≤64))
    (sub_le_sub_right et 1) pos (by norm_num : (0:ℝ)≤5/10^24/64)
  rw [gronwallBound_of_K_ne_0 (by norm_num : (64:ℝ)≠0)]
  linarith only [e1,e2]

#print axioms sharp_ignition
#print axioms physical_rate_difference
#print axioms physical_rate_error
#print axioms exp_sixteen
#print axioms gronwall_quarter
end HopfSpec.RateAudit
