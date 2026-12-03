import LeftArcCalibrated

noncomputable section
namespace HopfSpec.QuadraticField
open BurntTightInputs

def gap : ℝ := zndTemperature 0-ignitionTemp
def slope : ℝ := ignition leftParam (zndTemperature 0)*leftParam/gap^2
def chemCoeff : ℝ := rate leftParam*slope
def chemApprox : ℚ := 1740163059514924/10^15

private def qbox (a b : ℚ) (h : a ≤ b) : QInterval := ⟨(a,b),h⟩
private theorem point (a : ℚ) : encloses (NonemptyInterval.pure a) (a:ℝ) := ⟨le_rfl,le_rfl⟩

theorem chemApprox_error : |chemCoeff-(chemApprox:ℝ)| ≤ 4/10^15 := by
  let J := qbox (110874318006154472054286036/10^26) (110874318006154472054286037/10^26) (by decide +kernel)
  let C := qbox (chemApprox-4/10^15) (chemApprox+4/10^15) (by decide +kernel)
  have hgap := boxAdd_sound temperature_ok (boxNeg_sound (point (83/1250)))
  have inv := reciprocalCheck_sound (J:=J) (by decide +kernel) hgap
  have val := boxMul_sound LeftArc.calibrated_rate_mem (boxMul_sound
    (boxMul_sound (boxMul_sound ignition_ok (point (5/2))) inv) inv)
  have narrow := containedCheck_sound (J:=C) (by decide +kernel) val
  have formula : chemCoeff = rate leftParam *
      (((ignition leftParam (zndTemperature 0)*((5/2:ℚ):ℝ))*
      (zndTemperature 0+ -((83/1250:ℚ):ℝ))⁻¹)*(zndTemperature 0+ -((83/1250:ℚ):ℝ))⁻¹) := by
    unfold chemCoeff slope gap ignitionTemp leftParam
    push_cast
    simp only [sub_eq_add_neg,div_eq_mul_inv,pow_two,mul_inv_rev]
    ring
  rw [←formula] at narrow
  have a := narrow.1
  have b := narrow.2
  dsimp [qbox,C] at a b
  push_cast at a b
  rw [abs_le]
  constructor <;> linarith only [a,b]

theorem rate_bound : |rate leftParam| ≤ 10 := by
  have h := LeftArc.calibrated_rate_mem
  norm_num [encloses,rateBox] at h
  exact abs_le.mpr ⟨by linarith only [h.1],by linarith only [h.2]⟩

theorem chem_bound : |chemCoeff| ≤ 2 := by
  have a := abs_le.mp chemApprox_error
  norm_num [chemApprox] at a
  exact abs_le.mpr ⟨by linarith only [a.1],by linarith only [a.2]⟩

theorem ignition_small : |ignition leftParam (zndTemperature 0)|≤1/10 := by
  let C := qbox 0 (1/10) (by norm_num)
  have h := containedCheck_sound (J:=C) (by decide +kernel) ignition_ok
  have a := h.1
  have b := h.2
  norm_num [C,qbox] at a b
  exact abs_le.mpr ⟨by linarith only [a],b⟩

#print axioms chemApprox_error
end HopfSpec.QuadraticField
