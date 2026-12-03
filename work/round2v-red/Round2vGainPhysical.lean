import Round2vGainChecked
import Round2vGainEstimate
import Round2uRowsChecked
noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch Set Metric

theorem physical_bound (z : RowArray) (q : Row) {ε : ℝ} (hε : 0 ≤ ε)
    (errors : ∀ j k l, |entryError z j k l| ≤ ε) :
    fourAbsRow z q ≤ 2631754 * ε := by
  have cap : (gainQ q : ℝ) ≤ 2631754 := by exact_mod_cast gain_bound q
  exact (fourAbsRow_le z q errors).trans (mul_le_mul_of_nonneg_right cap hε)

theorem orbit_of_last_entries
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    (rows : ∀ q : Row, q ≠ 0 → q ≠ 1 → q ≠ 2706 →
      (∑ j : Row, |FrozenRows.coeff q j|) ≤ 8/10^11)
    (errors : ∀ z∈closedBall (0:RowArray) 1, ∀ j k l, |entryError z j k l| ≤ 4/10^8) :
    HasMatchedOrbit := by
  apply FrozenRows.orbit_from_remaining_rows reports
    (β:=2631754*(4/10^8)) (by norm_num) (by norm_num) rows
  exact fun z hz q => physical_bound z q (by norm_num) (errors z hz)

end HopfSpec.MixedReport.FourGain
