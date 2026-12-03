import HopfSpec.FirstBlockField

noncomputable section
namespace HopfSpec.BurntTightInputs

private def qp (q : ℚ) : QInterval := NonemptyInterval.pure q
private theorem point (q : ℚ) : encloses (qp q) (q:ℝ) := ⟨le_rfl,le_rfl⟩
private def unitBox (n : ℤ) (d : ℕ) : QInterval :=
  ⟨((n:ℚ)/10^d,(n+1:ℚ)/10^d),div_le_div_of_nonneg_right (by linarith) (by positivity)⟩

def vol := unitBox 256021309485055003498814297118 30
def temp := unitBox 9683221204539823687079956712 28
def phi := unitBox 62545689947805887933055 24

/-- Narrow target attained by the external 32-panel interval quadrature. -/
def tightRateBox : QInterval :=
  ⟨(905296050884127102025293829281/10^29,905296050884127102025293829507/10^29),by decide +kernel⟩

/-- The wider calibration interval suffices for the physical propagator bound. -/
def rateBox : QInterval :=
  ⟨(905296050884126/10^14,905296050884129/10^14),by decide +kernel⟩

theorem rate_of_tight {k : ℝ} (hk : encloses tightRateBox k) : encloses rateBox k :=
  containedCheck_sound (by decide +kernel) hk

theorem volume_ok : encloses vol (zndVolume 0) := by
  let d : ℚ := 6636243161/15625000000
  let rootBox := unitBox 65170511913287899230260854633907 32
  have hr := sqrtCheck_sound (I:=qp d) (J:=rootBox) (by decide +kernel) (point d)
  have h₁ := hr.1
  have h₂ := hr.2
  norm_num [unitBox,rootBox] at h₁ h₂
  have he : zndVolume 0 = (151869/125000-Real.sqrt (d:ℝ))/(11/5) := by
    norm_num [d,zndVolume,gammaG,freshEnergy,heat]
  rw [he]
  norm_num [encloses,vol,unitBox]
  constructor <;> linarith only [h₁,h₂]

theorem temperature_ok : encloses temp (zndTemperature 0) := by
  let c : ℚ := 50623/50000
  have h := boxMul_sound (boxMul_sound volume_ok (boxAdd_sound (point c) (boxNeg_sound volume_ok))) (point 5)
  have he : zndTemperature 0 = (zndVolume 0*((c:ℝ)+ -zndVolume 0))*(5:ℝ) := by
    unfold zndTemperature gammaG freshEnergy c; push_cast; ring
  rw [he]
  exact containedCheck_sound (by decide +kernel) h

theorem ignition_ok : encloses phi (ignition leftParam (zndTemperature 0)) := by
  have hgap := boxAdd_sound temperature_ok (boxNeg_sound (point (83/1250)))
  let invGap := unitBox 110874318006154472054286036 26
  have hinv := reciprocalCheck_sound (J:=invGap) (by decide +kernel) hgap
  have harg := boxMul_sound (boxNeg_sound (point (5/2))) hinv
  have hexp := expCheck_sound (J:=phi) (m:=4) (n:=28) (by decide +kernel) harg
  rw [ignition,if_pos (strongBranch_hot (z:=0) ⟨le_rfl,zero_le_one⟩)]
  norm_num [leftParam,ignitionTemp,div_eq_mul_inv,sub_eq_add_neg] at hexp ⊢; exact hexp

private def aBox := boxMul (boxAdd (qp (1+623/50000)) (boxMul (qp (-2)) vol)) (qp 20)
private def cBox := boxMul (boxMul vol (boxAdd vol (qp (-1-623/50000)))) (qp 20)
private def dBox := boxMul vol (qp (-20))
private def heatBox := boxMul vol (qp (-62/5))
private def mBox := boxMul (boxMul vol vol) (qp 20)
def jacBox (K : QInterval) : Matrix (Fin 4) (Fin 4) QInterval :=
  !![aBox,qp (-4),qp 0,qp 0;
     cBox,dBox,heatBox,heatBox;
     qp 0,qp 0,qp 0,mBox;
     qp 0,qp 0,boxMul K phi,boxNeg mBox]

theorem jacobian_ok {K : QInterval} (hK : encloses K (rate leftParam)) (i j : Fin 4) :
    encloses (jacBox K i j) (burntJacobian leftParam i j) := by
  have aa := boxMul_sound (boxAdd_sound (point (1+623/50000)) (boxMul_sound (point (-2)) volume_ok)) (point 20)
  have cc := boxMul_sound (boxMul_sound volume_ok (boxAdd_sound volume_ok (point (-1-623/50000)))) (point 20)
  have dd := boxMul_sound volume_ok (point (-20))
  have hh := boxMul_sound volume_ok (point (-62/5))
  have mm := boxMul_sound (boxMul_sound volume_ok volume_ok) (point 20)
  have rr := boxMul_sound hK ignition_ok
  have z := point 0
  have f := point (-4)
  have nn := boxNeg_sound mm
  fin_cases i <;> fin_cases j
  · change encloses aBox ((1-2*zndVolume 0+(1/5)*(623/10000))/(1/20))
    convert aa using 1; push_cast; ring
  · change encloses (qp (-4)) (-(1/5)/(1/20))
    convert f using 1; norm_num
  · change encloses (qp 0) (0:ℝ)
    simpa only [Rat.cast_zero] using z
  · change encloses (qp 0) (0:ℝ)
    simpa only [Rat.cast_zero] using z
  · change encloses cBox (zndVolume 0*(zndVolume 0-1-(1/5)*(623/10000))/(1/20))
    convert cc using 1; push_cast; ring
  · change encloses dBox (-zndVolume 0/(1/20))
    convert dd using 1; push_cast; ring
  · change encloses heatBox (-zndVolume 0*(31/50)/(1/20))
    convert hh using 1; push_cast; ring
  · change encloses heatBox (-zndVolume 0*(31/50)/(1/20))
    convert hh using 1; push_cast; ring
  · change encloses (qp 0) (0:ℝ)
    simpa only [Rat.cast_zero] using z
  · change encloses (qp 0) (0:ℝ)
    simpa only [Rat.cast_zero] using z
  · change encloses (qp 0) (0:ℝ)
    simpa only [Rat.cast_zero] using z
  · change encloses mBox ((zndVolume 0)^2/(1/20))
    convert mm using 1; push_cast; ring
  · change encloses (qp 0) (0:ℝ)
    simpa only [Rat.cast_zero] using z
  · change encloses (qp 0) (0:ℝ)
    simpa only [Rat.cast_zero] using z
  · exact rr
  · change encloses (boxNeg mBox) (-((zndVolume 0)^2)/(1/20))
    convert nn using 1; push_cast; ring

#print axioms volume_ok
#print axioms temperature_ok
#print axioms ignition_ok
#print axioms jacobian_ok
end HopfSpec.BurntTightInputs
