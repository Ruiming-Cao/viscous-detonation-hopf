import QuadraticBilinear
import QuadraticIgnition

noncomputable section
open private expansion terms V T P in HopfSpec.burnt_remainder_lipschitz
namespace HopfSpec.QuadraticField

def R3 (u : ProfilePoint) : ProfilePoint :=
  let w := 20*((u 0)^2*u 3)
  let g := ignition leftParam (zndTemperature 0+u 1)-ignition leftParam (zndTemperature 0)-slope*u 1
  ![0,10*(u 0)^3,w,rate leftParam*g*u 2-w]

theorem cubic_identity {u : ProfilePoint} (hu : ‖u‖≤1/100) :
    baseField u-baseMatrix u-Q u u=R3 u := by
  have fq : baseField u-baseMatrix u=burntRemainder leftParam u := by
    unfold baseField baseMatrix burntRemainder
    rw [burntJacobian_derivative]
  rw [fq,expansion leftParam hu]
  ext j
  fin_cases j <;> simp [R3,Q,terms,V,T,P,gasCoeff,fluxCoeff,chemCoeff] <;> ring

theorem polynomial_expansion {u : ProfilePoint} (hu : ‖u‖≤1/100) :
    baseField u=baseMatrix u+Q u u+R3 u := by
  rw [← cubic_identity hu]
  abel

theorem cubic_remainder {u : ProfilePoint} (hu : ‖u‖≤1/100) :
    ‖baseField u-baseMatrix u-Q u u‖≤50*‖u‖^3 := by
  rw [cubic_identity hu]
  have c (i : Fin 4) : |u i|≤‖u‖ := norm_le_pi_norm u i
  have cub (i : Fin 4) := pow_le_pow_left₀ (abs_nonneg (u i)) (c i) 3
  have prod (i j : Fin 4) : |u i|^2*|u j|≤‖u‖^3 := by
    rw [pow_succ ‖u‖ 2]
    exact mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) (c i) 2) (c j) (abs_nonneg _) (sq_nonneg _)
  let g := ignition leftParam (zndTemperature 0+u 1)-ignition leftParam (zndTemperature 0)-slope*u 1
  have ig : |g| ≤ 3*|u 1|^2 := ignition_taylor ((c 1).trans hu)
  have chem : |rate leftParam*g*u 2| ≤ 30*‖u‖^3 := by
    simp only [abs_mul]
    calc _ ≤ (10*(3*|u 1|^2))*|u 2| := mul_le_mul_of_nonneg_right
              (mul_le_mul rate_bound ig (abs_nonneg _) (by norm_num)) (abs_nonneg _)
         _ = 30*(|u 1|^2*|u 2|) := by ring
         _ ≤ _ := mul_le_mul_of_nonneg_left (prod 1 2) (by norm_num)
  have flux : |20*((u 0)^2*u 3)| ≤ 20*‖u‖^3 := by
    simp only [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<20),abs_pow]
    exact mul_le_mul_of_nonneg_left (prod 0 3) (by norm_num)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro k
  fin_cases k
  · change |(0:ℝ)|≤_; rw [abs_zero]; positivity
  · change |10*(u 0)^3|≤_
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<10),abs_pow]
    linarith only [cub 0,pow_nonneg (norm_nonneg u) 3]
  · exact flux.trans (by linarith only [pow_nonneg (norm_nonneg u) 3])
  · exact ((abs_sub _ _).trans (add_le_add chem flux)).trans_eq (by ring)

#print axioms polynomial_expansion
#print axioms cubic_remainder
end HopfSpec.QuadraticField
