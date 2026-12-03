import MatchingRowCheck

open scoped BigOperators
namespace HopfSpec.FrozenMatching
open LeftArc.WeightedBatch

def gainWord (row i k : Nat) : Nat :=
  absTicks ((row >>> (64*(2+4*i+k))) % 2^64)

def gainBound (row : Nat) : Nat := accumulate (fun i =>
  (gainWord row i 0 + gainWord row i 1 + gainWord row i 2 + gainWord row i 3) *
    absTicks packedWeights[i]!) 352

def gainPass (q : Nat) : Bool := decide
  (gainBound packedA[q]! ≤ 942 * absTicks packedWeights[q/4]! * 2^1074)

theorem gainBound_eq (q : Row) :
    gainBound packedA[q.val]! =
      ∑ i : Fin 352, ∑ k : Fin 4,
        absTicks (wordAt q (sourceRow i k))*absTicks packedWeights[i.val]! := by
  unfold gainBound
  rw [accumulate_eq]
  apply Finset.sum_congr rfl
  intro i _
  rw [Fin.sum_univ_four]
  simp only [Nat.add_mul]
  rfl

private theorem nodeWeight_real (i : Fin 677) :
    (nodeWeight i : ℝ) = (absTicks packedWeights[i.val]! : ℝ)/(2:ℝ)^1074 := by
  unfold nodeWeight rationalWord
  simp only [weightWord_unsigned,if_true,Rat.cast_div,Rat.cast_natCast,Rat.cast_pow,Rat.cast_ofNat]

theorem gainPass_sound (q : Row) (pass : gainPass q.val = true) :
    (∑ i : Fin 352, ∑ k : Fin 4,
      |(entry q (sourceRow i k) : ℝ)| *(nodeWeight ⟨i.val,by omega⟩ : ℝ)) ≤
        942*(rowWeight q : ℝ) := by
  have nbound := of_decide_eq_true (show decide _ = true from pass)
  change gainBound packedA[q.val]! ≤ 942 * weightTicks q * 2^1074 at nbound
  rw [gainBound_eq] at nbound
  have rbound : (∑ i : Fin 352, ∑ k : Fin 4,
      (absTicks (wordAt q (sourceRow i k)) : ℝ)*(absTicks packedWeights[i.val]! : ℝ)) ≤
      942*(weightTicks q : ℝ)*(2:ℝ)^1074 := by exact_mod_cast nbound
  have expr : (∑ i : Fin 352, ∑ k : Fin 4,
      |(entry q (sourceRow i k) : ℝ)| *(nodeWeight ⟨i.val,by omega⟩ : ℝ)) =
        (∑ i : Fin 352, ∑ k : Fin 4,
          (absTicks (wordAt q (sourceRow i k)) : ℝ)*(absTicks packedWeights[i.val]! : ℝ)) /
          ((2:ℝ)^1074*2^1074) := by
    simp only [abs_entry_real,nodeWeight_real,Finset.sum_div,div_mul_div_comm]
  rw [expr,real_rowWeight,div_le_iff₀ (by positivity : (0:ℝ)<2^1074*2^1074)]
  exact rbound.trans_eq (by ring)

#print axioms gainPass_sound
end HopfSpec.FrozenMatching

