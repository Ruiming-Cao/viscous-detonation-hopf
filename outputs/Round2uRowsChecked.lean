import Round2uActualRow
import Round2uBatch0000
import Round2uBatch0001
import Round2uAssembly

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch Set Metric

theorem orbit_from_remaining_rows
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧ derivativeAt (batchIndex 43 (by decide) j))
    {β : ℝ} (hb : 0≤β) (room : (8/10^11:ℝ)+β<109927979/10^9)
    (rows : ∀ q : Row, q≠0 → q≠1 → q≠2706 → (∑ j : Row, |coeff q j|)≤8/10^11)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) : HasMatchedOrbit := by
  apply RowBatch.orbit_given_rows reports hb room _ variation
  intro q
  by_cases h0 : q=0
  · subst q; exact RowBatch.r0000
  by_cases h1 : q=1
  · subst q; exact RowBatch.r0001
  by_cases hm : q=2706
  · subst q; exact RowKernel.sum2706_bounds.2.le.trans (by norm_num)
  exact rows q h0 h1 hm
#print axioms physical_row2706
#print axioms alpha_floor
#print axioms orbit_from_remaining_rows
end HopfSpec.MixedReport.FrozenRows
