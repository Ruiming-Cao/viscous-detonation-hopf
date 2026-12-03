import HopfSpec.Spectrum
import HopfSpec.Spaces

noncomputable section
open Filter Set
open scoped Topology
namespace HopfSpec

structure Branch where
  radius : ℝ
  beta : ℝ
  param : ℝ → ℝ
  period : ℝ → ℝ
  wave : ℝ → Field
  inverseAmp : ℝ → ℝ

def active (h : Branch) := Ioo 0 h.radius
/-- Periodic waves have their own periods. Compare them at equal fractions
of a cycle, in one common choice of spatial and temporal origins. -/
def continuousBranch (h : Branch) : Prop :=
  ∀ r ∈ Ico 0 h.radius, ∀ ε > 0, ∀ᶠ v in 𝓝[Ico 0 h.radius] r,
    ∀ θ ∈ Icc (0:ℝ) 1,
      hNear 2 (h.wave v (θ*h.period v)) (h.wave r (θ*h.period r)) ε
def sameOrbit (u v : Field) : Prop :=
  ∃ b θ : ℝ, ∀ t, u t = translated v b (t+θ)
def nonstationary (u : Field) : Prop := ∃ t, u t ≠ u 0
def locallyUnique (b : SpectralData) (c ω : ℝ) (h : Branch) : Prop :=
  ∃ ε > 0, ∃ η > 0, ∀ (a P : ℝ) (u : Field),
    |a-c| < η → |P-2*Real.pi/ω| < η → periodicWave a P u → nonstationary u →
    (∀ t, hNear 2 (u t) (b.profile a) ε) →
    ∃ r ∈ active h, a = h.param r ∧ sameOrbit u (h.wave r)

/-- Linear variation of u_f + τ_m dy_f/dt, where the reference level
in the moving coordinate moves by -w_τ / (d_x τ). -/
def visibleMode (b : SpectralData) (c ω : ℝ) : Prop :=
  ∃ x₀ : ℝ, b.profile c x₀ 0 = marker ∧
    (∀ x, b.profile c x 0 = marker → x ≤ x₀) ∧
    deriv (fun x => b.profile c x 0) x₀ ≠ 0 ∧
    ∃ w : Mode, isMode c (b.profile c) (iw ω) w ∧
      Tendsto (traceAt w) atBot (𝓝 0) ∧ Tendsto (traceAt w) atTop (𝓝 0) ∧
      w x₀ 1 - ((deriv (fun x => b.profile c x 1) x₀ : ℂ) + marker * iw ω) *
        w x₀ 0 / (deriv (fun x => b.profile c x 0) x₀ : ℂ) ≠ 0

/-- The two one-sided little-o statements are expressed as ratios.
Actual differentiability is included since Lean's total derivative alone
cannot express that assumption. -/
def curvature (c : ℝ) (h : Branch) : Prop :=
  (∀ r ∈ active h, DifferentiableAt ℝ h.param r) ∧
  Tendsto (fun r => (h.param r - c - h.beta*r^2)/r^2) (𝓝[>] 0) (𝓝 0) ∧
  Tendsto (fun r => (deriv h.param r - 2*h.beta*r)/r) (𝓝[>] 0) (𝓝 0)
def inverseLaw (c : ℝ) (h : Branch) : Prop :=
  (∃ η > 0, ∀ a ∈ Ioo c (c+η), h.inverseAmp a ∈ active h ∧
    h.param (h.inverseAmp a) = a ∧
    ∀ r ∈ active h, h.param r = a → r = h.inverseAmp a) ∧
  Tendsto (fun a => h.inverseAmp a / Real.sqrt (a-c)) (𝓝[>] c)
    (𝓝 (1/Real.sqrt h.beta))

/-- lo and hi can also be supplied explicitly by an eventual certificate. -/
def saturation (b : SpectralData) (c ω : ℝ) (h : Branch) (lo hi : ℚ) : Prop :=
  0 < h.radius ∧ 0 < h.beta ∧ 0 < lo ∧ (lo:ℝ) ≤ h.beta ∧ h.beta ≤ (hi:ℝ) ∧
  1/Real.sqrt (hi:ℝ) ≤ 1/Real.sqrt h.beta ∧
  1/Real.sqrt h.beta ≤ 1/Real.sqrt (lo:ℝ) ∧
  h.param 0 = c ∧ h.period 0 = 2*Real.pi/ω ∧
  h.wave 0 = (fun _ => b.profile c) ∧
  continuousBranch h ∧ ContinuousOn h.period (Ico 0 h.radius) ∧
  Tendsto h.period (𝓝[>] 0) (𝓝 (2*Real.pi/ω)) ∧
  curvature c h ∧ inverseLaw c h ∧ locallyUnique b c ω h ∧ visibleMode b c ω ∧
  ∀ r ∈ active h, h.param r ∈ Ioo c rightParam ∧
    periodicWave (h.param r) (h.period r) (h.wave r) ∧
    ∃ f : ℝ → ℝ, isFront (h.wave r) f ∧
      harmonic (h.period r) (h.wave r) f = r

def stability (h : Branch) : Prop :=
  ∀ r ∈ active h, orbitallyStable (h.param r) (h.wave r)

/-- The profile family is an input. Only its Evans representative and the
actual branches and constants are witnesses of the assertion. -/
def ForFamilyWithBounds (p : ℝ → Profile) (lo hi : ℚ) : Prop :=
  ∃ D : ℝ → ℂ → ℂ, let b : SpectralData := ⟨p, D⟩
  benchmark b ∧
  ∃ c ω : ℝ, onset b c ω ∧
    (∀ c' ω' : ℝ, onset b c' ω' → c' = c ∧ ω' = ω) ∧
    ∃ h : Branch, saturation b c ω h lo hi ∧ stability h

/-- The target for a specified physical profile family. -/
def FinalStatement (p : ℝ → Profile) : Prop := ∃ lo hi : ℚ, ForFamilyWithBounds p lo hi
def WithBounds (lo hi : ℚ) : Prop := ∃ p : ℝ → Profile, ForFamilyWithBounds p lo hi
/-- Closed existence statement when only the physical equations and endstates
are specified. Identification with a particular continued branch is separate. -/
def ClosedRealization : Prop := ∃ lo hi : ℚ, WithBounds lo hi
def Refutation (p : ℝ → Profile) : Prop := ¬ FinalStatement p
def ClosedRefutation : Prop := ¬ ClosedRealization

end HopfSpec
