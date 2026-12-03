import HopfSpec.Model

noncomputable section
open Filter Set MeasureTheory
open scoped Topology BigOperators ContDiff
namespace HopfSpec

/-- Squared Euclidean length of the four conservative components. -/
def squareLength (v : State) : ℝ := ∑ i, (v i)^2
def weakStep (f g : Profile) : Prop :=
  ∀ (i : Fin 4) (φ : ℝ → ℝ), ContDiff ℝ ∞ φ → HasCompactSupport φ →
    (∫ x : ℝ, f x i * deriv φ x) = -(∫ x : ℝ, g x i * φ x)
/-- Graph of the inhomogeneous H^n norm, using distributional derivatives;
the squared integrals are used only with measurability and finiteness. -/
def sobolevSize (n : ℕ) (f : Profile) (size : ℝ) : Prop :=
  ∃ j : ℕ → Profile, j 0 = f ∧
    (∀ k ≤ n, (∀ i, AEStronglyMeasurable (fun x => j k x i) volume) ∧
      Integrable (fun x => squareLength (j k x))) ∧
    (∀ k < n, weakStep (j k) (j (k+1))) ∧
    size = Real.sqrt (∑ k ∈ Finset.range (n+1), ∫ x : ℝ, squareLength (j k x))
def initialSize (f : Profile) (size : ℝ) : Prop :=
  sobolevSize 4 (fun x => (1+x^2) • f x) size
def hNear (n : ℕ) (f g : Profile) (ε : ℝ) : Prop :=
  ∃ s, sobolevSize n (f-g) s ∧ s < ε
def linftyLE (f g : Profile) (M : ℝ) : Prop :=
  ∀ᵐ x : ℝ ∂volume, Real.sqrt (squareLength (f x-g x)) ≤ M
def translated (v : Field) (b t : ℝ) : Profile := fun x => v t (x-b)
def orbitLE (f : Profile) (v : Field) (M : ℝ) : Prop :=
  ∀ ε > 0, ∃ b θ : ℝ, linftyLE f (translated v b θ) (M+ε)
def fixedPhaseLimit (u v : Field) : Prop :=
  ∃ b θ : ℝ, ∀ ε > 0, ∀ᶠ t in atTop,
    linftyLE (u t) (translated v b (t+θ)) ε
def forwardSolution (a : ℝ) (u : Field) (f : Profile) : Prop :=
  u 0 = f ∧ ContinuousOn (Function.uncurry u) (Ici (0:ℝ) ×ˢ (univ : Set ℝ)) ∧
  (∀ ε > 0, ∀ᶠ t in 𝓝[>] (0:ℝ), linftyLE (u t) f ε) ∧
  ∀ t > 0, isSolutionAt a u t
def orbitallyStable (a : ℝ) (v : Field) : Prop :=
  ∃ δ > 0, ∃ C > 0, ∀ (v₀ : Profile) (s₀ : ℝ),
    Continuous v₀ → initialSize v₀ s₀ → s₀ < δ →
    (∀ x, admissible (v 0 x + v₀ x)) →
    ∃ u : Field, forwardSolution a u (v 0+v₀) ∧
      (∀ t ≥ 0, orbitLE (u t) v (C*s₀)) ∧ fixedPhaseLimit u v

end HopfSpec
