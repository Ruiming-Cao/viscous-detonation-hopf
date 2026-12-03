import Round2uFrozenCoeff

namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch

/-- A uniform per-entry tolerance suffices for the contraction budget. -/
def Cap (q j : Row) : Prop := |coeff q j| ≤ 1/10^10
instance (q j : Row) : Decidable (Cap q j) := inferInstanceAs (Decidable (_ ≤ _))

theorem sum_cap {q : Row} (h : ∀ j, Cap q j) :
    ∑ j : Row, |coeff q j| ≤ 2708/10^10 := by
  calc
    _ ≤ ∑ _j : Row, (1/10^10:ℚ) := Finset.sum_le_sum (fun j _ => h j)
    _ = _ := by simp; norm_num

end HopfSpec.MixedReport.FrozenRows
