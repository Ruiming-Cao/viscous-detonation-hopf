import Round2hTaylorCheck
import LeftArcCalibrated

namespace HopfSpec.Round2hTaylor
open MovingTaylor
def physical : Parameters :=
  let V := BurntTightInputs.vol
  let P := point (623/50000)
  let vshift := sub (sub V (point 1)) P
  ⟨V,point (31/50),sub (sub (boxMul (point (3/2)) V) (point 1)) P,
   boxMul (point 20) (boxAdd (sub (point 1) (boxMul (point 2) V)) P),
   boxMul (boxMul (point 20) V) vshift,BurntTightInputs.rateBox,
   sub BurntTightInputs.temp (point (83/1250))⟩

theorem physical_valid : Valid physical := by
  have v := BurntTightInputs.volume_ok
  have p : encloses (point (623/50000)) (gammaG*freshEnergy) := by
    norm_num [gammaG,freshEnergy,encloses,point]
  constructor
  · exact v
  · simpa [heat] using point_ok (31/50)
  · have e := sub_ok (sub_ok (boxMul_sound (point_ok (3/2)) v) (point_ok 1)) p
    convert e using 1
    unfold MovingField.eg
    push_cast
    ring
  · simpa [MovingField.a00] using boxMul_sound (point_ok 20)
      (boxAdd_sound (sub_ok (point_ok 1) (boxMul_sound (point_ok 2) v)) p)
  · simpa [MovingField.a10] using boxMul_sound (boxMul_sound (point_ok 20) v)
      (sub_ok (sub_ok v (point_ok 1)) p)
  · exact HopfSpec.LeftArc.calibrated_rate_mem
  · simpa [constantGap,ignitionTemp] using sub_ok BurntTightInputs.temperature_ok (point_ok (83/1250))

#print axioms physical_valid
end HopfSpec.Round2hTaylor
