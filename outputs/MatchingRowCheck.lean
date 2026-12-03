import MatchingRawCostBridge
import MatchingRowArithmetic

open scoped BigOperators
namespace HopfSpec.FrozenMatching
open LeftArc.WeightedBatch

theorem rowBound_eq (q : Row) : rowBound packedA[q.val]! = rawRowTicks q := by
  unfold rowBound rawRowTicks
  rw [accumulate_eq]
  apply Finset.sum_congr rfl
  intro i _
  rw [Fin.sum_univ_four]
  simp only [inputTerm, Nat.mod_eq_of_lt i.isLt]
  rfl

theorem rowPass_sound (q : Row) (h : rowPass q.val = true) :
    100000*rawRowTicks q ≤ 22207*weightTicks q*2^210 := by
  have e := of_decide_eq_true (show decide _ = true from h)
  rwa [rowBound_eq q] at e

end HopfSpec.FrozenMatching
