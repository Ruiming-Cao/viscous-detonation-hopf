import HopfSpec.Calibration
import Mathlib.Tactic.FieldSimp

noncomputable section
open Set
open private clock clock_zero clock_half in HopfSpec.rate_pos
open private logClock_deriv in clock_half
namespace HopfSpec.RatePrimitive

/-- The scaled volume coordinate at fuel one half and at fuel one, respectively. -/
def halfNode : ℝ := 25 * zndVolume (1/2) - 7/2
def fullNode : ℝ := 25 * zndVolume 1 - 7/2

/-- The benchmark's exact primitive, composed with the fuel coordinate. -/
def benchmarkClock (a : ℝ) (Z : ℝ → ℝ) (t : ℝ) := clock a (Real.log (Z t))

theorem segment_error {a l u ε : ℝ} {Z Z' W W' : ℝ → ℝ} (ord : l ≤ u)
    (hz : ∀ t ∈ Icc l u, 0 < Z t ∧ Z t ≤ 1)
    (dz : ∀ t ∈ Icc l u, HasDerivAt Z (Z' t) t)
    (dw : ∀ t ∈ Icc l u, HasDerivAt W (W' t) t)
    (defect : ∀ t ∈ Icc l u,
      |W' t - (1 / (ignition a (zndTemperature (Z t)) * Z t)) * Z' t| ≤ ε) :
    |(W l - W u) - (benchmarkClock a Z l - benchmarkClock a Z u)| ≤ ε*(u-l) := by
  let F : ℝ → ℝ := fun t => W t - benchmarkClock a Z t
  let D : ℝ → ℝ := fun t => W' t - (1 / (ignition a (zndTemperature (Z t)) * Z t)) * Z' t
  have diff t (ht : t ∈ Icc l u) : HasDerivWithinAt F (D t) (Icc l u) t :=
    ((dw t ht).sub ((logClock_deriv a (hz t ht).1 (hz t ht).2).comp t (dz t ht))).hasDerivWithinAt
  have e := (convex_Icc l u).norm_image_sub_le_of_norm_hasDerivWithin_le diff defect
    (show u ∈ Icc l u from ⟨ord,le_rfl⟩) (show l ∈ Icc l u from ⟨le_rfl,ord⟩)
  change |(W l-benchmarkClock a Z l)-(W u-benchmarkClock a Z u)| ≤ ε*|l-u| at e
  rw [abs_of_nonpos (sub_nonpos.mpr ord)] at e
  convert e using 2 <;> ring

/-- At the true endpoints the clock difference equals ten times the calibrated rate. -/
theorem exact_endpoints {a : ℝ} {Z : ℝ → ℝ} (hhalf : Z halfNode = 1/2)
    (hfull : Z fullNode = 1) :
    benchmarkClock a Z fullNode - benchmarkClock a Z halfNode = 10 * rate a := by
  rw [benchmarkClock,benchmarkClock,hfull,hhalf,Real.log_one,clock_zero,clock_half]; ring

/-- Endpoint evaluation errors add to the derivative error before division by ten. -/
theorem rate_enclosure {a lhs rhs : ℝ} {Z W : ℝ → ℝ} {e eL eR : ℝ}
    (hhalf : Z halfNode = 1/2) (hfull : Z fullNode = 1)
    (hd : |(W fullNode-W halfNode)-(benchmarkClock a Z fullNode-benchmarkClock a Z halfNode)| ≤ e)
    (hl : |W fullNode-lhs| ≤ eL) (hr : |W halfNode-rhs| ≤ eR) :
    (lhs-rhs-(e+eL+eR))/10 ≤ rate a ∧ rate a ≤ (lhs-rhs+(e+eL+eR))/10 := by
  rw [exact_endpoints hhalf hfull] at hd
  rcases abs_le.mp hd with ⟨h₁,h₂⟩
  rcases abs_le.mp hl with ⟨h₃,h₄⟩
  rcases abs_le.mp hr with ⟨h₅,h₆⟩
  constructor <;> linarith only [h₁,h₂,h₃,h₄,h₅,h₆]

/-- Derivative defect after clearing the two nonzero denominators. -/
theorem exp_poly_defect {a h h' z z' p p' : ℝ} (hh : h ≠ 0) (hz : z ≠ 0) :
    (Real.exp (a/h)*(-(a*h')/h^2)*p + Real.exp (a/h)*p') -
      Real.exp (a/h)*z'/z =
      Real.exp (a/h)*(z*h^2*p'-a*z*h'*p-z'*h^2)/(z*h^2) := by
  field_simp; ring

#print axioms segment_error
#print axioms exact_endpoints
#print axioms rate_enclosure
#print axioms exp_poly_defect
end HopfSpec.RatePrimitive

