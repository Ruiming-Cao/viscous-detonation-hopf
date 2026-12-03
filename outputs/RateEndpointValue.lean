import RateEndpoints
import RatePrimitiveData

noncomputable section
namespace HopfSpec.RateEndpoints
open RatePrimitiveData

private def horner (t : QInterval) : List ℚ → QInterval
  | [] => NonemptyInterval.pure 0
  | a::p => boxAdd (NonemptyInterval.pure a) (boxMul t (horner t p))

private theorem horner_sound {I : QInterval} {t : ℝ} (ht : encloses I t) (p : List ℚ) :
    encloses (horner I p) (RatePrimitiveData.eval p t) := by
  induction p with
  | nil => simp [encloses,horner,RatePrimitiveData.eval]
  | cons a p ih =>
    exact boxAdd_sound (show encloses (NonemptyInterval.pure a) (a:ℝ) from ⟨le_rfl,le_rfl⟩)
      (boxMul_sound ht ih)

def value (z : ℝ) := Real.exp (leftParam/(zndTemperature z-ignitionTemp)) *
  P (25*zndVolume z-7/2)

def differenceBox : QInterval :=
  ⟨(9052960508841270/10^14,9052960508841272/10^14), by decide +kernel⟩

set_option maxRecDepth 30000
set_option maxHeartbeats 8000000
theorem difference_ok : encloses differenceBox (value 1-value (1/2)) := by
  have a := boxMul_sound expOne_ok (horner_sound tOne_ok coeff)
  have b := boxMul_sound expHalf_ok (horner_sound tHalf_ok coeff)
  have e := boxAdd_sound a (boxNeg_sound b)
  exact containedCheck_sound (J:=differenceBox) (by decide +kernel) e

#print axioms difference_ok
end HopfSpec.RateEndpoints
