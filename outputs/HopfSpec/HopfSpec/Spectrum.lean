import HopfSpec.Model
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.Analytic.Basic

noncomputable section
open Filter Set
open scoped Topology
namespace HopfSpec

abbrev CVec := Fin 4 → ℂ
abbrev Trace := Fin 7 → ℂ
abbrev Mode := ℝ → CVec
abbrev M7 := Matrix (Fin 7) (Fin 7) ℂ

/-- Complexification of the real first variation at the actual steady profile. -/
def variation (g : State → State → State) (v w : State) (h j : CVec) : CVec :=
  fun i => Complex.mk
    (deriv (fun b : ℝ => g (fun n => v n+b*(h n).re) (fun n => w n+b*(j n).re) i) 0)
    (deriv (fun b : ℝ => g (fun n => v n+b*(h n).im) (fun n => w n+b*(j n).im) i) 0)
def linRhs (a : ℝ) (p : Profile) (h : Mode) (x : ℝ) : CVec :=
  deriv (fun y => variation movingFlux (p y) (deriv p y) (h y) (deriv h y)) x +
  variation (fun v _ => source a v) (p x) (deriv p x) (h x) (deriv h x)
def isMode (a : ℝ) (p : Profile) (freq : ℂ) (h : Mode) : Prop :=
  ContDiff ℝ 2 h ∧ ∀ x, linRhs a p h x = freq • h x
def traceAt (h : Mode) (x : ℝ) : Trace :=
  ![h x 0,h x 1,h x 2,h x 3,deriv h x 1,deriv h x 2,deriv h x 3]
def traceSpace (a : ℝ) (p : Profile) (freq : ℂ) (side : Filter ℝ) : Set Trace :=
  {v | ∃ h, isMode a p freq h ∧ Tendsto (traceAt h) side (𝓝 0) ∧ traceAt h 0 = v}
def leftCols (m : M7) (i : Fin 4) : Trace := fun j => m j (Fin.castAdd 3 i)
def rightCols (m : M7) (i : Fin 3) : Trace := fun j => m j (Fin.natAdd 4 i)

/-- Analytic and separately full-rank bases, continued to the imaginary axis
from the open right half-plane; that continuation defines the boundary roots. -/
def evansOn (a : ℝ) (p : Profile) (D : ℂ → ℂ) (c : ℂ) (d : ℝ) : Prop :=
  ∃ m : ℂ → M7, ∀ z ∈ Metric.ball c d,
    (∀ i j, AnalyticAt ℂ (fun z' => m z' i j) z) ∧
    LinearIndependent ℂ (leftCols (m z)) ∧ LinearIndependent ℂ (rightCols (m z)) ∧
    D z = (m z).det ∧
    (0 < z.re →
      (↑(Submodule.span ℂ (range (leftCols (m z)))) : Set Trace) = traceSpace a p z atBot ∧
      (↑(Submodule.span ℂ (range (rightCols (m z)))) : Set Trace) = traceSpace a p z atTop)
def simpleRoot (D : ℂ → ℂ) (z : ℂ) : Prop :=
  D z = 0 ∧ deriv D z ≠ 0
structure SpectralData where
  profile : ℝ → Profile
  evans : ℝ → ℂ → ℂ
def benchmark (b : SpectralData) : Prop :=
  (∀ x, ContinuousOn (fun a => b.profile a x) (Icc leftParam rightParam)) ∧
  ∀ a ∈ Icc leftParam rightParam, halfLength a (rate a) ∧ isProfile a (b.profile a) ∧
    (∀ z : ℂ, 0 ≤ z.re → ∃ d > 0, evansOn a (b.profile a) (b.evans a) z d)
def iw (ω : ℝ) : ℂ := ω * Complex.I
def translationMode (p : Profile) : Mode := fun x i => (deriv p x i : ℂ)
def translationEigenmode (a : ℝ) (p : Profile) : Prop :=
  isMode a p 0 (translationMode p) ∧ (∃ x, translationMode p x ≠ 0) ∧
  Tendsto (traceAt (translationMode p)) atBot (𝓝 0) ∧
  Tendsto (traceAt (translationMode p)) atTop (𝓝 0)
def onset (b : SpectralData) (c ω : ℝ) : Prop :=
  c ∈ Ioo leftParam rightParam ∧ 0 < ω ∧
  (∀ a ∈ Icc leftParam c, translationEigenmode a (b.profile a)) ∧
  (∀ a ∈ Ico leftParam c, simpleRoot (b.evans a) 0 ∧
    ∀ z : ℂ, 0 ≤ z.re → b.evans a z = 0 → z = 0) ∧
  simpleRoot (b.evans c) 0 ∧ simpleRoot (b.evans c) (iw ω) ∧
  simpleRoot (b.evans c) (-iw ω) ∧
  (∀ z : ℂ, 0 ≤ z.re → b.evans c z = 0 → z=0 ∨ z=iw ω ∨ z= -iw ω) ∧
  ∃ (root : ℝ → ℂ) (α d η : ℝ), α > 0 ∧ d > 0 ∧ η > 0 ∧
    Ioo (c-η) (c+η) ⊆ Ioo leftParam rightParam ∧
    root c = iw ω ∧ ContinuousAt root c ∧ HasDerivAt (fun a => (root a).re) α c ∧
    (∀ a ∈ Ioo (c-η) (c+η), evansOn a (b.profile a) (b.evans a) (iw ω) d ∧
      root a ∈ Metric.ball (iw ω) d ∧ simpleRoot (b.evans a) (root a)) ∧
    ∀ a ∈ Ioo c (c+η), 0 < (root a).re ∧ 0 < (root a).im ∧
      simpleRoot (b.evans a) (starRingEnd ℂ (root a)) ∧
      ∀ z : ℂ, 0 < z.re → b.evans a z = 0 →
        z = root a ∨ z = starRingEnd ℂ (root a)

end HopfSpec
