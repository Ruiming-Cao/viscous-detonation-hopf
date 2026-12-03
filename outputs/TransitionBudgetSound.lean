import TransitionBudgetArithmetic
import MatchingRawCostBridge

noncomputable section
open scoped BigOperators
namespace HopfSpec.TransitionBudget
open FrozenMatching LeftArc.WeightedBatch

def source {n : ℕ} (h : n≤324) (i : Fin n) (k : Fin 4) : Row :=
  ⟨1410+4*i.val+k.val,by have := i.isLt; have := k.isLt; omega⟩
def entrance {n : ℕ} (h : n≤324) (i : Fin n) : Fin 677 :=
  ⟨352+i.val,by have := i.isLt; omega⟩

def moment {n : ℕ} (h : n≤324) (p : ℕ) (q : Row) : ℝ :=
  ∑ i : Fin n, ∑ k : Fin 4, |(entry q (source h i k) : ℝ)| * (nodeWeight (entrance h i) : ℝ)^p

private theorem nodeTicks_real (i : Fin 677) :
    (nodeWeight i : ℝ) = (absTicks packedWeights[i.val]! : ℝ)/(2:ℝ)^1074 := by
  unfold nodeWeight rationalWord
  simp only [weightWord_unsigned,if_true,Rat.cast_div,Rat.cast_natCast,Rat.cast_pow,Rat.cast_ofNat]

private theorem block_eq {n : ℕ} (h : n≤324) (p : ℕ) (q : Row) :
    blockBudget p packedA[q.val]! n =
      ∑ i : Fin n, ∑ k : Fin 4,
        absTicks (wordAt q (source h i k))*(inputWeight i.val)^p := by
  unfold blockBudget
  rw [accumulate_eq]
  apply Finset.sum_congr rfl
  intro i _
  rw [Fin.sum_univ_four]
  simp only [rowMagnitude,Nat.add_mul]
  rfl

private theorem moment_eq {n : ℕ} (h : n≤324) (p : ℕ) (q : Row) :
    moment h p q =
      (blockBudget p packedA[q.val]! n : ℝ)/((2:ℝ)^1074*((2:ℝ)^1074)^p) := by
  unfold moment
  rw [block_eq h]
  push_cast
  simp only [abs_entry_real,nodeTicks_real,Finset.sum_div,div_pow,div_mul_div_comm]
  rfl

/-- The first moment propagates a derivative defect; the second controls a
    center remainder on every node whose amplitude is bounded by 1000001 times its radius. -/
theorem test_sound {n g s : ℕ} (h : n≤324) (q : Row) (pass : test q.val n g s = true) :
    moment h 1 q ≤ (g:ℝ)*(rowWeight q:ℝ) ∧
    1000001^2*moment h 2 q ≤ ((s:ℝ)/10^6)*(rowWeight q:ℝ) := by
  have b := of_decide_eq_true (show decide _ = true from pass)
  change blockBudget 1 packedA[q.val]! n ≤ g*weightTicks q*2^1074 ∧
    10^6*1000001^2*blockBudget 2 packedA[q.val]! n ≤ s*weightTicks q*2^2148 at b
  have b1 : (blockBudget 1 packedA[q.val]! n : ℝ) ≤
      (g:ℝ)*(weightTicks q:ℝ)*(2:ℝ)^1074 := by exact_mod_cast b.1
  have b2 : (10:ℝ)^6*1000001^2*(blockBudget 2 packedA[q.val]! n:ℝ) ≤
      (s:ℝ)*(weightTicks q:ℝ)*(2:ℝ)^2148 := by exact_mod_cast b.2
  rw [moment_eq,moment_eq,real_rowWeight]
  constructor
  · rw [div_le_iff₀ (by positivity)]
    exact b1.trans_eq (by ring)
  · rw [←mul_div_assoc,div_le_iff₀ (by positivity)]
    calc
      _ ≤ (s:ℝ)*(weightTicks q:ℝ)*(2:ℝ)^2148/(10:ℝ)^6 := by linarith only [b2]
      _ = _ := by ring

#print axioms test_sound
end HopfSpec.TransitionBudget
