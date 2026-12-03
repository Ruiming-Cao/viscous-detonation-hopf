import Round2vArcChecked
import Round2vArcEstimate
import Round2uRowsChecked
noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FourGain
open FrozenMatching LeftArc.WeightedBatch Set Metric

theorem fourAbsRow_caps (z : RowArray) (q : Row) (ε : Fin 4 → ℝ) (hε : ∀ j, 0≤ε j)
    (errors : ∀ j k l, |entryError z j k l| ≤ ε j) :
    fourAbsRow z q ≤ ∑ j : Fin 4, (arcCap j : ℝ)*ε j := by
  apply (fourAbsRow_le_arcs z q ε errors).trans
  apply Finset.sum_le_sum
  intro j _
  exact mul_le_mul_of_nonneg_right (Rat.cast_le.mpr (arc_bound q j)) (hε j)

theorem fourAbsRow_budget (z : RowArray) (q : Row)
    (errors : ∀ j k l, |entryError z j k l| ≤ arcTol j) :
    fourAbsRow z q ≤ 100962548/10^9 := by
  rw [←budget_exact]
  apply fourAbsRow_caps z q _ _ errors
  intro j
  fin_cases j <;> first
    | exact (by norm_num : (0:ℝ) ≤ 5/10^4)
    | exact (by norm_num : (0:ℝ) ≤ 8/10^5)
    | exact (by norm_num : (0:ℝ) ≤ 22/10^9)

theorem orbit_of_arc_tolerances
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    (rows : ∀ q : Row, q ≠ 0 → q ≠ 1 → q ≠ 2706 →
      (∑ j : Row, |FrozenRows.coeff q j|) ≤ 8/10^11)
    (errors : ∀ z∈closedBall (0:RowArray) 1, ∀ j k l, |entryError z j k l| ≤ arcTol j) :
    HasMatchedOrbit := by
  apply FrozenRows.orbit_from_remaining_rows reports
    (β:=100962548/10^9) (by norm_num) (by norm_num) rows
  exact fun z hz q => fourAbsRow_budget z q (errors z hz)

end HopfSpec.MixedReport.FourGain
