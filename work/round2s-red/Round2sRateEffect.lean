import Round2sRate
import Round2qFlowFaces

noncomputable section
namespace HopfSpec.RateAudit
open VolumeFlow
open private spec burn from Round2qFlowFaces

def midField (y : ProfilePoint) : ProfilePoint :=
  let r := (rateMid:ℝ)*ignition leftParam (y 1)*(y 2-y 3)
  ![20*gasMomentum (y 0) (y 1),20*y 0*gasEnergy (y 0) (y 1) (y 2-y 3) (y 3),
    r,r-20*(y 0)^2*y 3]

/-- A bound on the velocity perturbation on the certified four-segment box. -/
theorem rate_field_error {y : ProfilePoint} (hy : y∈window) :
    ‖field y-midField y‖ ≤ 2/10^22 := by
  have ig := burn (show y 1 ≤ 8/25 from hy.2 1)
  have z : |y 2-y 3| ≤ 103/100 := by
    have a : 49/50 ≤ y 2 := hy.1 2
    have b : y 2 ≤ 51/50 := hy.2 2
    have c : -1/100 ≤ y 3 := hy.1 3
    have d : y 3 ≤ 3/20 := hy.2 3
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  have e : |(rate leftParam-(rateMid:ℝ))*ignition leftParam (y 1)*(y 2-y 3)| ≤ 2/10^22 := by
    rw [abs_mul,abs_mul,abs_of_nonneg ig.1]
    calc
      |rate leftParam-(rateMid:ℝ)| * ignition leftParam (y 1) * |y 2-y 3| ≤
          (49/10^21)*(1/256)*(103/100) := by
        apply mul_le_mul _ z (abs_nonneg _) (by positivity)
        exact mul_le_mul calibrated_rate ig.2 ig.1 (by positivity)
      _ ≤ 2/10^22 := by norm_num
  rw [spec hy]
  apply (pi_norm_le_iff_of_nonneg (by positivity : (0:ℝ)≤2/10^22)).mpr
  intro k
  fin_cases k <;> simp [midField,Pi.sub_apply,Real.norm_eq_abs] <;>
    first | positivity | (convert e using 2; ring)

#print axioms rate_field_error
end HopfSpec.RateAudit
