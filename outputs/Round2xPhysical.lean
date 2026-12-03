import Round2wPhysical
import Round2uRowsChecked
import Round2xFast0677

noncomputable section
open Set Metric
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch

/-- Four concrete rows have already been checked at the original, tighter tolerance. -/
theorem orbit_after_677
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j))
    (others : ∀ q : Row, q≠0 → q≠1 → q≠677 → q≠2706 → (∑ j : Row, |coeff q j|)≤1/25) :
    HasMatchedOrbit := by
  apply FourGain.orbit_from_relaxed_rows reports
  intro q
  by_cases h0 : q=0
  · subst q; exact RowBatch.r0000.trans (by norm_num)
  by_cases h1 : q=1
  · subst q; exact RowBatch.r0001.trans (by norm_num)
  by_cases h6 : q=677
  · subst q; exact FastRows.r0677.trans (by norm_num)
  by_cases hl : q=2706
  · subst q; exact RowKernel.sum2706_bounds.2.le.trans (by norm_num)
  exact others q h0 h1 h6 hl

#print axioms orbit_after_677
end HopfSpec.MixedReport.FrozenRows
