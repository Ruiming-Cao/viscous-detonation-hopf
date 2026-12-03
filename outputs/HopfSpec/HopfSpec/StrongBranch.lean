import HopfSpec.Model
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

noncomputable section
open Set
namespace HopfSpec

private def center := (gammaG+1)*(gammaG*freshEnergy+1)
private def constantTerm (z : ℝ) :=
  gammaG*(1+2*(gammaG+1)*freshEnergy+2*heat*(1-z))
private def disc (z : ℝ) := center^2 - (gammaG+2)*constantTerm z

def jumpPolynomial (z v : ℝ) := (gammaG+2)*v^2-2*center*v+constantTerm z

private theorem volume_formula (z : ℝ) :
    zndVolume z = (center-Real.sqrt (disc z))/(gammaG+2) := by
  unfold zndVolume disc center constantTerm
  ring_nf

private theorem disc_bounds {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    (3/5:ℝ)^2 < disc z ∧ disc z < 1 := by
  obtain ⟨h₀,h₁⟩ := hz
  unfold disc center constantTerm gammaG heat freshEnergy
  constructor <;> linarith

/-- The physical volume is the strictly smaller of two distinct real roots. -/
theorem strongBranch_root {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    ∃ w > zndVolume z, ∀ v, jumpPolynomial z v = 0 ↔ v = zndVolume z ∨ v = w := by
  have hD := (disc_bounds hz).1
  have hs := Real.sq_sqrt (show 0 ≤ disc z by linarith)
  have hp := Real.sqrt_pos.2 (show 0 < disc z by linarith)
  have hg : 0 < gammaG+2 := by norm_num [gammaG]
  rw [volume_formula]
  refine ⟨(center+Real.sqrt (disc z))/(gammaG+2), (div_lt_div_iff_of_pos_right hg).2 (by linarith), ?_⟩
  intro v
  have hfac : ((gammaG+2)*v-(center-Real.sqrt (disc z))) *
      ((gammaG+2)*v-(center+Real.sqrt (disc z))) = (gammaG+2)*jumpPolynomial z v := by
    unfold jumpPolynomial
    have hs' : (Real.sqrt (disc z))^2 = center^2-(gammaG+2)*constantTerm z := hs
    linear_combination -hs'
  rw [eq_div_iff hg.ne', eq_div_iff hg.ne']
  constructor
  · intro h
    rw [h, mul_zero, mul_eq_zero] at hfac
    rcases hfac with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · rintro (h|h)
    · have he : (gammaG+2)*v-(center-Real.sqrt (disc z)) = 0 := by linarith
      simpa [he, hg.ne'] using hfac.symm
    · have he : (gammaG+2)*v-(center+Real.sqrt (disc z)) = 0 := by linarith
      simpa [he, hg.ne'] using hfac.symm

theorem strongBranch_volume_bounds {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    1/12 < zndVolume z ∧ zndVolume z < 1/3 := by
  obtain ⟨hl,hu⟩ := disc_bounds hz
  have hl' := (Real.lt_sqrt (by norm_num : (0:ℝ) ≤ 3/5)).2 hl
  have hu' := (Real.sqrt_lt' (by norm_num : (0:ℝ) < 1)).2 (by simpa using hu)
  rw [volume_formula]
  have hA : gammaG+2 = 11/5 := by norm_num [gammaG]
  rw [hA]
  constructor
  · apply (lt_div_iff₀ (by norm_num : (0:ℝ) < 11/5)).2
    unfold center gammaG freshEnergy
    linarith only [hu']
  · apply (div_lt_iff₀ (by norm_num : (0:ℝ) < 11/5)).2
    unfold center gammaG freshEnergy
    linarith only [hl']

theorem strongBranch_hot {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    ignitionTemp < zndTemperature z := by
  obtain ⟨hl,hu⟩ := strongBranch_volume_bounds hz
  unfold zndTemperature ignitionTemp gammaG freshEnergy
  nlinarith [mul_nonneg (show 0 ≤ zndVolume z by linarith)
    (show 0 ≤ 1/3-zndVolume z by linarith)]

theorem continuous_zndTemperature : Continuous zndTemperature := by
  have hv : Continuous zndVolume := by
    unfold zndVolume
    fun_prop
  unfold zndTemperature
  fun_prop

/-- Substituting the mass and momentum jump conditions (u = 1-v and
p = Γ e₊ + 1-v) into the conserved total-energy flux gives this quadratic. -/
theorem jumpPolynomial_energy (z v : ℝ) : jumpPolynomial z v =
    -2*gammaG*((v*(gammaG*freshEnergy+1-v)/gammaG + (1-v)^2/2)
      -(gammaG*freshEnergy+1-v)*(1-v) + heat*z - (freshEnergy+heat)) := by
  unfold jumpPolynomial center constantTerm gammaG
  ring

/-- All three conserved inviscid fluxes in the moving frame coincide with
their fresh-side values. At z = 0 this gives the actual burned state. -/
theorem strongBranch_jump {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    let v := zndVolume z
    let u := 1-v
    let e := zndTemperature z
    let p := gammaG*e/v
    v+u = 1 ∧ u-p = -gammaG*freshEnergy ∧
      (e+u^2/2) - p*u + heat*z = freshEnergy+heat := by
  dsimp only
  have hv : 0 < zndVolume z := lt_trans (by norm_num) (strongBranch_volume_bounds hz).1
  have hpress : gammaG*zndTemperature z/zndVolume z = gammaG*freshEnergy+1-zndVolume z := by
    unfold zndTemperature
    field_simp [hv.ne', show gammaG ≠ 0 by norm_num [gammaG]]
  rw [hpress]
  obtain ⟨w, _, hroot⟩ := strongBranch_root hz
  have h := (hroot (zndVolume z)).2 (Or.inl rfl)
  rw [jumpPolynomial_energy] at h
  change -2*gammaG*(zndTemperature z + _ - _ + _ - _) = 0 at h
  have hg : -2*gammaG ≠ 0 := by norm_num [gammaG]
  have he := (mul_eq_zero.mp h).resolve_left hg
  exact ⟨by ring,by ring,by linarith only [he]⟩

end HopfSpec
