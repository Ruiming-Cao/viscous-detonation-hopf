import LeftArcPhysicalJumps
import RatePrimitiveComparison
import RateEndpointValue

noncomputable section
namespace HopfSpec.LeftArc
open LeftArcNodes

private theorem endpoint_value (z : ℝ) :
    RatePrimitive.W (RateVolume.scaledParam z) = RateEndpoints.value z := by
  unfold RatePrimitive.W RateEndpoints.value RateVolume.H
  rw [RateVolume.scaledParam_volume]
  rfl

/-- The physical calibration integral is in the box used by the left shooting batch. -/
theorem calibrated_rate_mem : encloses BurntTightInputs.rateBox (rate leftParam) := by
  have err := abs_le.mp RatePrimitive.comparison
  simp only [endpoint_value] at err
  have vals := RateEndpoints.difference_ok
  norm_num [encloses,RateEndpoints.differenceBox] at vals
  norm_num [encloses,BurntTightInputs.rateBox]
  constructor <;> linarith only [err.1,err.2,vals.1,vals.2]

/-- Unconditional center-jump bounds for the 352 independent quarter intervals. -/
theorem calibrated_quarter_jumps :
    ∃ U : NodeEvolution, NodeFlow baseField U ∧
      ‖U (1/4) (corrected 0)-corrected 1‖ ≤ 51/10^43 ∧
      ∀ (i : Fin 352) (j : Fin 4),
        let x := corrected i.castSucc
        let y := corrected i.succ
        |U (1/4) x j-y j| ≤ |dyadicMatrix.mulVec x j-y j|+
          (564/10^15)*‖x‖+49600*‖x‖^2 :=
  batch_from_rate calibrated_rate_mem

#print axioms calibrated_rate_mem
#print axioms calibrated_quarter_jumps
end HopfSpec.LeftArc
