import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Data.Matrix.Notation

/-! The benchmark of Barker et al., in Lagrangian mass coordinates. Fields below
are stored in the moving coordinate ξ = y - t; their first argument is time. -/
noncomputable section
open Filter MeasureTheory
open scoped Topology Interval ContDiff
namespace HopfSpec

abbrev State := Fin 4 → ℝ
abbrev Profile := ℝ → State
abbrev Field := ℝ → Profile
def gammaG : ℝ := 1/5
def heat : ℝ := 31/50
def diffusivity : ℝ := 1/20
def freshEnergy : ℝ := 623/10000
def ignitionTemp : ℝ := 83/1250
def leftParam : ℝ := 5/2
def rightParam : ℝ := 3
def internal (v : State) := v 2 - (v 1)^2/2
def pressure (v : State) := gammaG * internal v / v 0
def admissible (v : State) : Prop :=
  0 < v 0 ∧ 0 < internal v ∧ 0 ≤ v 3 ∧ v 3 ≤ 1
def ignition (a T : ℝ) : ℝ :=
  if ignitionTemp < T then Real.exp (-a / (T - ignitionTemp)) else 0

/-- The compressed (smaller-root) branch at residual fuel z. The fresh state
at +∞ lies ahead of the Neumann jump and is specified separately. -/
def zndVolume (z : ℝ) : ℝ :=
  ((gammaG+1)*(gammaG*freshEnergy+1) -
    Real.sqrt ((gammaG+1)^2*(gammaG*freshEnergy+1)^2 -
      gammaG*(gammaG+2)*(1+2*(gammaG+1)*freshEnergy+2*heat*(1-z)))) / (gammaG+2)
def zndTemperature (z : ℝ) : ℝ :=
  zndVolume z * (gammaG*freshEnergy+1-zndVolume z) / gammaG
/-- Integrating z' = k φ(T(z)) z from z(-10)=1/2 to z(0-)=1. -/
def rate (a : ℝ) : ℝ :=
  (∫ z in (1/2 : ℝ)..1, 1 / (ignition a (zndTemperature z) * z)) / 10
/-- The half-length convention in the original coordinates, independently
of the quadrature used to define the rate. -/
def halfLength (a k : ℝ) : Prop :=
  0 < k ∧ ∃ z : ℝ → ℝ, z 0 = 1 ∧ z (-10) = 1/2 ∧ Tendsto z atBot (𝓝 0) ∧
    ∀ x ≤ 0, 0 < z x ∧ z x ≤ 1 ∧ HasDerivWithinAt z
      (k * ignition a (zndTemperature (z x)) * z x) (Set.Iic 0) x
def fresh : State := ![1, 0, freshEnergy, 1]
def burnt : State :=
  ![zndVolume 0, 1-zndVolume 0, zndTemperature 0+(1-zndVolume 0)^2/2, 0]
def marker : ℝ := (burnt 0 + fresh 0)/2
def consumption (a : ℝ) (v : State) := rate a * ignition a (internal v) * v 3
def source (a : ℝ) (v : State) : State :=
  ![0, 0, heat * consumption a v, -consumption a v]
def advective (v : State) : State :=
  ![-v 1, pressure v, pressure v * v 1, 0]
def diffusive (v w : State) : State :=
  ![0, diffusivity*w 1/v 0,
    (diffusivity*v 1*w 1 + diffusivity*(w 2-v 1*w 1))/v 0,
    diffusivity*w 3/(v 0)^2]
/-- Viscous flux minus advective flux plus sU, with s=1. -/
def movingFlux (v w : State) : State := diffusive v w - advective v + v
def rhs (a : ℝ) (p : Profile) (x : ℝ) : State :=
  deriv (fun y => movingFlux (p y) (deriv p y)) x + source a (p x)
def endStates (p : Profile) : Prop :=
  Tendsto p atBot (𝓝 burnt) ∧ Tendsto p atTop (𝓝 fresh)
def isProfile (a : ℝ) (p : Profile) : Prop :=
  ContDiff ℝ ∞ p ∧ endStates p ∧
    (∀ x, admissible (p x)) ∧ (∀ x, rhs a p x = 0)
def isSolutionAt (a : ℝ) (u : Field) (t : ℝ) : Prop :=
  ContDiff ℝ 2 (u t) ∧ ∀ x, admissible (u t x) ∧
    HasDerivAt (fun t' => u t' x) (rhs a (u t) x) t
def periodicWave (a P : ℝ) (u : Field) : Prop :=
  P > 0 ∧ Continuous (Function.uncurry u) ∧ Function.Periodic u P ∧
    (∀ t, isSolutionAt a u t ∧ endStates (u t))
def isFront (u : Field) (f : ℝ → ℝ) : Prop :=
  Differentiable ℝ f ∧ ∀ t, (u t (f t - t)) 0 = marker ∧
    deriv (fun x => u t x 0) (f t - t) ≠ 0 ∧
    ∀ x, u t x 0 = marker → x ≤ f t - t
def frontSpeed (u : Field) (f : ℝ → ℝ) (t : ℝ) : ℝ :=
  u t (f t-t) 1 + marker * deriv f t
def harmonic (P : ℝ) (u : Field) (f : ℝ → ℝ) : ℝ :=
  (2/P) * ‖∫ t in (0:ℝ)..P, (frontSpeed u f t : ℂ) *
    Complex.exp (-Complex.I * ((2*Real.pi*t/P : ℝ) : ℂ))‖

end HopfSpec
