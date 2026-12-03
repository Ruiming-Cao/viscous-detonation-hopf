import Round2uRowBridge

open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching RowKernel

def Budget (p q : ℕ) (d : ℤ) (s n b : ℕ) : Prop :=
  sumFrom (ab p q) s n * 10^16 ≤ (b:ℤ)*d
instance (p q d s n b) : Decidable (Budget p q d s n b) :=
  inferInstanceAs (Decidable (_ ≤ _))

theorem join {p q d s n m a b} (ha : Budget p q d s n a)
    (hb : Budget p q d (s+n) m b) : Budget p q d s (n+m) (a+b) := by
  unfold Budget at *
  rw [sumFrom_add,add_mul,Nat.cast_add,add_mul]
  exact add_le_add ha hb

theorem close_row (q : Row) {p b : ℕ} {d : ℤ} (raw : p=packedA[q.val]!)
    (den : d=IntCheck.denominator q) (budget : b≤800000)
    (blocks : Budget p q.val d 0 2708 b) : (∑ j : Row, |coeff q j|) ≤ 8/10^11 := by
  subst p d
  unfold Budget at blocks
  have bd : (b:ℤ) ≤ 800000 := by exact_mod_cast budget
  have h := blocks.trans (mul_le_mul_of_nonneg_right bd (IntCheck.denominator_pos q).le)
  have hq : (sumFrom (ab packedA[q.val]! q.val) 0 2708:ℚ)*10^16 ≤ 800000*(IntCheck.denominator q:ℚ) := by exact_mod_cast h
  rw [sum_eq,div_le_iff₀ (by exact_mod_cast IntCheck.denominator_pos q : (0:ℚ)<IntCheck.denominator q)]
  linarith only [hq]
end HopfSpec.MixedReport.FrozenRows.RowBatch
