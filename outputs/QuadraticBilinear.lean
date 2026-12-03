import QuadraticCoefficients

noncomputable section
namespace HopfSpec.QuadraticField

def gasCoeff : ℝ := 3*zndVolume 0/2-1-gammaG*freshEnergy
def fluxCoeff : ℝ := 40*zndVolume 0

/-- Unsymmetrised quadratic coefficient, with the first tensor index outermost. -/
def Q (x y : ProfilePoint) : ProfilePoint :=
  ![-20*(x 0*y 0),
    20*(gasCoeff*(x 0*y 0)-x 0*y 1-heat*(x 0*y 2+x 0*y 3)),
    fluxCoeff*(x 0*y 3),chemCoeff*(x 1*y 2)-fluxCoeff*(x 0*y 3)]

private theorem gas_bound : |gasCoeff| ≤ 65/100 := by
  rw [abs_le]; dsimp [gasCoeff,gammaG,freshEnergy]
  constructor <;> linarith only [burntVolume_certified.1,burntVolume_certified.2]
private theorem flux_bound : |fluxCoeff| ≤ 11 := by
  rw [abs_le]; dsimp [fluxCoeff]
  constructor <;> linarith only [burntVolume_certified.1,burntVolume_certified.2]

theorem Q_bound (x y : ProfilePoint) : ‖Q x y‖ ≤ 64*‖x‖*‖y‖ := by
  let r := ‖x‖*‖y‖
  have rn : 0≤r := mul_nonneg (norm_nonneg _) (norm_nonneg _)
  have pair (i j : Fin 4) : |x i*y j|≤r := by
    rw [abs_mul]
    exact mul_le_mul (norm_le_pi_norm x i) (norm_le_pi_norm y j) (abs_nonneg _) (norm_nonneg _)
  have scalar {a k b : ℝ} (ha : |a|≤k) (hb : |b|≤r) : |a*b|≤k*r := by
    rw [abs_mul]
    exact mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha)
  have flux := scalar flux_bound (pair 0 3)
  suffices ‖Q x y‖≤64*r by dsimp [r] at this; linarith only [this]
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro i
  fin_cases i
  · change |-20*(x 0*y 0)|≤_
    rw [abs_mul,abs_of_nonpos (by norm_num : (-20:ℝ)≤0)]
    linarith only [pair 0 0,rn]
  · change |20*(gasCoeff*(x 0*y 0)-x 0*y 1-heat*(x 0*y 2+x 0*y 3))|≤_
    have a := (abs_sub _ _).trans (add_le_add (scalar gas_bound (pair 0 0)) (pair 0 1))
    have b := (abs_add_le _ _).trans (add_le_add (pair 0 2) (pair 0 3))
    have c := mul_le_mul (show |heat|≤(31/50:ℝ) by rw [abs_of_pos (by norm_num [heat] : 0<heat)]; exact le_rfl) b (abs_nonneg _) (by norm_num : (0:ℝ)≤31/50)
    rw [←abs_mul] at c
    have d := (abs_sub _ _).trans (add_le_add a c)
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<20)]
    linarith only [d,rn]
  · exact flux.trans (by linarith only [rn])
  · change |chemCoeff*(x 1*y 2)-fluxCoeff*(x 0*y 3)|≤_
    exact ((abs_sub _ _).trans (add_le_add (scalar chem_bound (pair 1 2)) flux)).trans (by linarith only [rn])

theorem Q_add_left (x y z : ProfilePoint) : Q (x+y) z = Q x z + Q y z := by
  ext j; fin_cases j <;> simp [Q] <;> ring

theorem Q_add_right (x y z : ProfilePoint) : Q x (y+z) = Q x y + Q x z := by
  ext j; fin_cases j <;> simp [Q] <;> ring

theorem Q_smul_left (a : ℝ) (x y : ProfilePoint) : Q (a • x) y = a • Q x y := by
  ext j; fin_cases j <;> simp [Q,smul_eq_mul] <;> ring

theorem Q_smul_right (a : ℝ) (x y : ProfilePoint) : Q x (a • y) = a • Q x y := by
  ext j; fin_cases j <;> simp [Q,smul_eq_mul] <;> ring

theorem Q_diag_lipschitz (u z : ProfilePoint) :
    ‖Q u u-Q z z‖ ≤ 64*(‖u‖+‖z‖)*‖u-z‖ := by
  have e : Q u u-Q z z = Q u (u-z)+Q (u-z) z := by
    ext j; fin_cases j <;> simp [Q] <;> ring
  rw [e]
  exact ((norm_add_le _ _).trans (add_le_add (Q_bound _ _) (Q_bound _ _))).trans_eq (by ring)

#print axioms Q_bound
#print axioms Q_diag_lipschitz
end HopfSpec.QuadraticField
