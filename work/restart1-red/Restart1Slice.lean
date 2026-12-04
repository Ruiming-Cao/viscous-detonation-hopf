import Round2acPhysical

noncomputable section
open Filter Metric Topology Set
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes

abbrev TailPath := ℝ → CutoffPoint → ProfilePoint

def pinTail (X : ℝ → TailPath) (X₀ : TailPath) (a : ℝ) : TailPath :=
  if a=leftParam then X₀ else X a

theorem pinTail_base (X X₀) : pinTail X X₀ leftParam = X₀ := by simp [pinTail]

theorem actual_tail_germ {b X₀} (fr : Frame b X₀) {Y : TailPath}
    (exactY : ExactTailCoordinates leftParam b Y) {p : CutoffPoint} (hp : p∈U) :
    ∀ᶠ q in 𝓝 p, ∀ t≥0, Y t q = X₀ t q := by
  filter_upwards [isOpen_ball.mem_nhds hp] with q hq
  have bnd := mem_ball_zero_iff.mp hq
  have fit : 2*‖q‖ ≤ burntRadius := by
    change ‖q‖ < 2/10^23 at bnd
    unfold burntRadius
    linarith
  exact fun _ ht => exact_tail_unique base_mem exactY fr.1 fit ht

theorem pinTail_strict {X : ℝ → TailPath} {X₀ : TailPath} {p : CutoffPoint}
    {D : Labels →L[ℝ] ProfilePoint}
    (der : HasStrictFDerivAt (fun q : Labels => X q.1 0 q.2) D (leftParam,p))
    (base : ∀ᶠ q in 𝓝 p, X leftParam 0 q=X₀ 0 q) :
    HasStrictFDerivAt (fun q : Labels => pinTail X X₀ q.1 0 q.2) D (leftParam,p) := by
  apply der.congr_of_eventuallyEq
  filter_upwards [(continuous_snd.tendsto (leftParam,p)).eventually base] with q h
  by_cases e : q.1=leftParam
  · simpa [pinTail,e] using h
  · simp [pinTail,e]

theorem pinTail_conditions {X : ℝ → TailPath} {X₀ : TailPath} (b : ℝ → SaddleBlocks)
    (H : ℝ → SegmentEndpoints) (z : RowArray)
    (base : ∀ᶠ q in 𝓝 (free (b leftParam) (nodes z 0)), X leftParam 0 q=X₀ 0 q) :
    ∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (b p.1) (pinTail X X₀ p.1) (H p.1) p.2 ↔
      systemConditions (b p.1) (X p.1) (H p.1) p.2 := by
  have labels := ((free (b leftParam)).continuous.continuousAt.comp
    (node_strict 0 (leftParam,z)).continuousAt).tendsto
  filter_upwards [labels.eventually base] with p eqn
  by_cases e : p.1=leftParam
  · change X leftParam 0 (free (b leftParam) (nodes p.2 0)) =
      X₀ 0 (free (b leftParam) (nodes p.2 0)) at eqn
    rw [e,pinTail_base]
    simp only [systemConditions,graphRows,trace,eqn]
  · simp only [pinTail,if_neg e]

#print axioms actual_tail_germ
#print axioms pinTail_strict
#print axioms pinTail_conditions
end HopfSpec.MixedReport.Parametric
