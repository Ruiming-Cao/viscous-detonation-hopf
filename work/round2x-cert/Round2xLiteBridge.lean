import Round2xLite
import Round2uRowBridge

noncomputable section
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.LiteBridge
open FrozenMatching LeftArc.WeightedBatch

theorem left_eq : ∀ (i : Fin 2) (c : Fin 4), LiteRows.left i c = RowKernel.lword i c := by decide +kernel

theorem col_eq (p n : ℕ) (c : Fin 4) : LiteRows.colTick p n c=RowKernel.colTick p n c := by
  unfold LiteRows.colTick RowKernel.colTick
  simp only [left_eq]
  rfl

theorem ab_eq (p q j : ℕ) : LiteRows.ab p q j=RowKernel.ab p q j := by
  simp only [LiteRows.ab, RowKernel.ab,col_eq,Int.natCast_natAbs]
  rfl

theorem sum_eq (p q s n : ℕ) :
    LiteRows.sumFrom (LiteRows.ab p q) s n=RowKernel.sumFrom (RowKernel.ab p q) s n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [LiteRows.sumFrom,RowKernel.sumFrom,ih,ab_eq]

theorem close_row (q : Row) {p : ℕ} (raw : p=packedA[q.val]!) (h : LiteRows.budget p q.val) :
    (∑ j : Row, |coeff q j|)≤1/25 := by
  subst p
  unfold LiteRows.budget at h
  rw [sum_eq] at h
  change _ ≤ IntCheck.denominator q at h
  have s : (RowKernel.sumFrom (RowKernel.ab packedA[q.val]! q.val) 0 2708 : ℚ)*25≤
      (IntCheck.denominator q:ℚ) := by exact_mod_cast h
  rw [RowKernel.sum_eq,div_le_iff₀ (by exact_mod_cast IntCheck.denominator_pos q : 0<(IntCheck.denominator q:ℚ))]
  linarith only [s]
end HopfSpec.MixedReport.FrozenRows.LiteBridge
