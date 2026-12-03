import BurntTightInputs

noncomputable section
namespace HopfSpec.RateEndpoints

def cell (n : ℤ) (k : ℕ) : QInterval :=
  ⟨((n:ℚ)/10^k,(n+1:ℚ)/10^k), div_le_div_of_nonneg_right (by linarith) (by positivity)⟩

private def q (x : ℚ) := NonemptyInterval.pure x
private theorem pt (x : ℚ) : encloses (q x) (x:ℝ) := ⟨le_rfl, le_rfl⟩

set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

def volHalfBox := cell 1726252881875235515987675470274624357558966 43
def tHalfBox := cell 81563220468808878996918867568656089389 38
def expHalfBox := cell 44549551238771162733030115561 27

theorem volHalf_ok : encloses volHalfBox (zndVolume (1/2:ℝ)) := by
  let d : ℚ := 10898743161/15625000000
  let S := cell 835176365987448186482711396539582641337027416287 48
  have hl := (sqrtCheck_sound (I:=q d) (J:=S) (by decide +kernel) (pt d)).1
  have hu := (sqrtCheck_sound (I:=q d) (J:=S) (by decide +kernel) (pt d)).2
  have he : zndVolume (1/2:ℝ) = (151869/125000-Real.sqrt (d:ℝ))/(11/5) := by
    norm_num [d,zndVolume,gammaG,freshEnergy,heat]
  rw [he]
  norm_num [S,cell] at hl hu
  norm_num [encloses,volHalfBox,cell]
  constructor <;> linarith only [hl,hu]

theorem tHalf_ok : encloses tHalfBox (25*zndVolume (1/2:ℝ)-7/2) := by
  have v := volHalf_ok
  norm_num [encloses,volHalfBox,tHalfBox,cell] at v ⊢
  constructor <;> linarith only [v.1,v.2]

theorem expHalf_ok :
    encloses expHalfBox (Real.exp (leftParam/(zndTemperature (1/2:ℝ)-ignitionTemp))) := by
  have v := volHalf_ok
  have temp := boxMul_sound (boxMul_sound v (boxAdd_sound (pt (50623/50000)) (boxNeg_sound v))) (pt 5)
  have gap := boxAdd_sound temp (pt (-83/1250))
  have inv := reciprocalCheck_sound (J:=cell 1518640832264917368223789808306206533 36) (by decide +kernel) gap
  have arg := boxMul_sound (pt (5/2)) inv
  have ex := expCheck_sound (J:=expHalfBox) (m:=8) (n:=35) (by decide +kernel) arg
  norm_num [leftParam,zndTemperature,gammaG,freshEnergy,ignitionTemp,div_eq_mul_inv] at ex ⊢
  ring_nf at ex ⊢
  exact ex

#print axioms tHalf_ok
#print axioms expHalf_ok

def volOneBox := cell 1045018181818181818181818181818181818181818 43
def tOneBox := cell (-88745454545454545454545454545454545455) 38
def expOneBox := cell 458153659180887780231339778613 27

theorem volOne_ok : encloses volOneBox (zndVolume (1:ℝ)) := by
  let d : ℚ := 15161243161/15625000000
  let S := cell 985048000000000000000000000000000000000000000000 48
  have hl := (sqrtCheck_sound (I:=q d) (J:=S) (by decide +kernel) (pt d)).1
  have hu := (sqrtCheck_sound (I:=q d) (J:=S) (by decide +kernel) (pt d)).2
  have he : zndVolume (1:ℝ) = (151869/125000-Real.sqrt (d:ℝ))/(11/5) := by
    norm_num [d,zndVolume,gammaG,freshEnergy,heat]
  rw [he]
  norm_num [S,cell] at hl hu
  norm_num [encloses,volOneBox,cell]
  constructor <;> linarith only [hl,hu]

theorem tOne_ok : encloses tOneBox (25*zndVolume (1:ℝ)-7/2) := by
  have v := volOne_ok
  norm_num [encloses,volOneBox,tOneBox,cell] at v ⊢
  constructor <;> linarith only [v.1,v.2]

theorem expOne_ok :
    encloses expOneBox (Real.exp (leftParam/(zndTemperature (1:ℝ)-ignitionTemp))) := by
  have v := volOne_ok
  have temp := boxMul_sound (boxMul_sound v (boxAdd_sound (pt (50623/50000)) (boxNeg_sound v))) (pt 5)
  have gap := boxAdd_sound temp (pt (-83/1250))
  have inv := reciprocalCheck_sound (J:=cell 2450881851296585521030079511243271252 36) (by decide +kernel) gap
  have arg := boxMul_sound (pt (5/2)) inv
  have ex := expCheck_sound (J:=expOneBox) (m:=8) (n:=35) (by decide +kernel) arg
  norm_num [leftParam,zndTemperature,gammaG,freshEnergy,ignitionTemp,div_eq_mul_inv] at ex ⊢
  ring_nf at ex ⊢
  exact ex

#print axioms tOne_ok
#print axioms expOne_ok
end HopfSpec.RateEndpoints
