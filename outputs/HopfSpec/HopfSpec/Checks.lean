import HopfSpec.Statement
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Tactic.Linarith

noncomputable section
open Filter Set
open scoped Topology ContDiff
namespace HopfSpec

/-- Pointwise conservative change of energy residual, in both directions.
`dF` is the spatial derivative of the entire moving flux. -/
theorem energyEquations_iff (a : ℝ) (v dt dF : State) :
    (dt 2 = dF 2 + source a v 2 ∧ dt 3 = dF 3 + source a v 3) ↔
    (dt 2 + heat * dt 3 = dF 2 + heat * dF 3 ∧
     dt 3 = dF 3 - consumption a v) := by
  change (_ = _ + heat * consumption a v ∧ _ = _ + -consumption a v) ↔ _
  constructor
  · rintro ⟨he, hz⟩
    exact ⟨by rw [he, hz]; ring, by simpa only [sub_eq_add_neg] using hz⟩
  · rintro ⟨he, hz⟩
    rw [hz] at he
    exact ⟨by linarith only [he], by simpa only [sub_eq_add_neg] using hz⟩

theorem totalEnergyFlux (v w : State) :
    movingFlux v w 2 + heat * movingFlux v w 3 =
      (diffusivity*v 1*w 1 + diffusivity*(w 2-v 1*w 1))/v 0 +
      heat * (diffusivity*w 3/(v 0)^2) - pressure v * v 1 + (v 2 + heat*v 3) := by
  change ((diffusivity*v 1*w 1 + diffusivity*(w 2-v 1*w 1))/v 0 -
      pressure v*v 1 + v 2) + heat * (diffusivity*w 3/(v 0)^2 - 0 + v 3) = _
  ring

/-- Addition of the gas and species flux derivatives is legitimate whenever
the two scalar flux components have their indicated derivatives. -/
theorem totalEnergyDerivative {e z : ℝ → ℝ} {de dz x : ℝ}
    (he : HasDerivAt e de x) (hz : HasDerivAt z dz x) :
    HasDerivAt (fun y => e y + heat * z y) (de + heat * dz) x :=
  he.add (hz.const_mul heat)

theorem translatedRhs (a b x : ℝ) (p : Profile) :
    rhs a (fun y => p (y-b)) x = rhs a p (x-b) := by
  unfold rhs
  simp only [deriv_comp_sub_const]
  rw [deriv_comp_sub_const (fun y => movingFlux (p y) (deriv p y)) b x]

theorem translatedSolution (a b θ t : ℝ) (u : Field) (hu : isSolutionAt a u (t+θ)) :
    isSolutionAt a (fun s x => u (s+θ) (x-b)) t := by
  obtain ⟨hx, ht⟩ := hu
  refine ⟨hx.comp (contDiff_id.sub contDiff_const), ?_⟩
  intro x
  obtain ⟨hv, hd⟩ := ht (x-b)
  refine ⟨hv, ?_⟩
  rw [translatedRhs]
  exact hd.comp_add_const t θ

/-- Rendering the existential closed realization as a union of statements
about particular input families does not quantify over every such family. -/
theorem closed_iff_exists_family : ClosedRealization ↔ ∃ p, FinalStatement p := by
  constructor
  · rintro ⟨lo, hi, p, h⟩
    exact ⟨p, lo, hi, h⟩
  · rintro ⟨p, lo, hi, h⟩
    exact ⟨lo, hi, p, h⟩

theorem closedRefutation_iff : ClosedRefutation ↔ ∀ p, Refutation p := by
  change (¬ ClosedRealization) ↔ ∀ p, ¬ FinalStatement p
  rw [closed_iff_exists_family]
  exact not_exists

theorem weakStep_iff_tests_all_orders (f g : Profile) :
    weakStep f g ↔ ∀ (i : Fin 4) (φ : ℝ → ℝ),
      (∀ n : ℕ, ContDiff ℝ n φ) → HasCompactSupport φ →
      (∫ x : ℝ, f x i * deriv φ x) = -(∫ x : ℝ, g x i * φ x) := by
  constructor
  · intro h i φ hall
    exact h i φ (contDiff_infty.mpr hall)
  · intro h i φ hφ
    exact h i φ (contDiff_infty.mp hφ)

end HopfSpec
