import HopfSpec.Calibration
import HopfSpec.RateSmooth
import HopfSpec.Spectrum

noncomputable section
open Set
open scoped ContDiff
namespace HopfSpec

theorem benchmark_rate_unique {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    halfLength a (rate a) ∧ ∃! k : ℝ, halfLength a k := by
  have h : 0 ≤ a := le_trans (by norm_num [leftParam]) ha.1
  exact ⟨halfLength_rate h, rate a, halfLength_rate h, fun _ hk => rate_unique hk⟩

/-- The calibrated rate is now discharged in the original spectral benchmark. -/
theorem benchmark_iff_after_calibration (b : SpectralData) : benchmark b ↔
    (∀ x, ContinuousOn (fun a => b.profile a x) (Icc leftParam rightParam)) ∧
    ∀ a ∈ Icc leftParam rightParam, isProfile a (b.profile a) ∧
      ∀ z : ℂ, 0 ≤ z.re → ∃ d > 0, evansOn a (b.profile a) (b.evans a) z d := by
  constructor
  · rintro ⟨hc,h⟩
    exact ⟨hc,fun a ha => (h a ha).2⟩
  · rintro ⟨hc,h⟩
    exact ⟨hc,fun a ha => ⟨(benchmark_rate_unique ha).1,h a ha⟩⟩

end HopfSpec
