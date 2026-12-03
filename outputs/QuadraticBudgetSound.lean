import QuadraticBudgetArithmetic
import MatchingRawCostBridge
import TransitionNodes

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticBudget
open FrozenMatching LeftArc.WeightedBatch
set_option maxRecDepth 16384

abbrev Arc := Fin 48
def localArc (i : Arc) : Fin 324 := ⟨64+i.val,by have := i.isLt; omega⟩
def initial (i : Arc) : Fin 325 := (localArc i).castSucc
def terminal (i : Arc) : Fin 325 := (localArc i).succ
def entrance (i : Arc) := TransitionNodes.globalNode (initial i)
def source (i : Arc) (k : Fin 4) : Row := ⟨1410+4*(64+i.val)+k.val,by have := i.isLt; have := k.isLt; omega⟩
def w (i : Arc) : ℝ := (nodeWeight (entrance i):ℝ)
def moment (p : ℕ) (q : Row) : ℝ :=
  ∑ i : Arc, ∑ k : Fin 4, |(entry q (source i k) : ℝ)| * (w i)^p

private theorem w_real (i : Arc) :
    w i = (TransitionBudget.inputWeight (64+i.val) : ℝ)/(2:ℝ)^1074 := by
  have pos := weightWord_unsigned (entrance i)
  unfold w nodeWeight rationalWord
  rw [if_pos pos]
  push_cast
  rfl

private theorem ticks_eq (p : ℕ) (q : Row) :
    budgetTicks p packedA[q.val]! =
      ∑ i : Arc, ∑ k : Fin 4, absTicks (wordAt q (source i k))*
        (TransitionBudget.inputWeight (64+i.val))^p := by
  unfold budgetTicks
  rw [accumulate_eq]
  apply Finset.sum_congr rfl
  intro i _
  rw [Fin.sum_univ_four]
  simp only [TransitionBudget.rowMagnitude,Nat.add_mul]
  rfl

private theorem moment_eq (p : ℕ) (q : Row) :
    moment p q = (budgetTicks p packedA[q.val]! : ℝ)/((2:ℝ)^1074*((2:ℝ)^1074)^p) := by
  unfold moment
  rw [ticks_eq]
  push_cast
  simp only [abs_entry_real,w_real,Finset.sum_div,div_pow,div_mul_div_comm]

theorem moment_bounds_of_pass (q : Row) (pass : rowPass q.val = true) :
    moment 1 q ≤ 129*(rowWeight q:ℝ) ∧
    1000001^2*moment 2 q ≤ (694/1000)*(rowWeight q:ℝ) ∧
    1000001^3*moment 3 q ≤ (968/10^11)*(rowWeight q:ℝ) := by
  have b := of_decide_eq_true (show decide _ = true from pass)
  change budgetTicks 1 packedA[q.val]! ≤ 129* weightTicks q * 2^1074 ∧
    1000*1000001^2*budgetTicks 2 packedA[q.val]! ≤ 694*weightTicks q*2^2148 ∧
    10^11*1000001^3*budgetTicks 3 packedA[q.val]! ≤ 968*weightTicks q*2^3222 at b
  have b1 : (budgetTicks 1 packedA[q.val]! : ℝ) ≤ 129*(weightTicks q:ℝ)*(2:ℝ)^1074 := by exact_mod_cast b.1
  have b2 : (1000:ℝ)*1000001^2*(budgetTicks 2 packedA[q.val]!:ℝ) ≤ 694*(weightTicks q:ℝ)*(2:ℝ)^2148 := by exact_mod_cast b.2.1
  have b3 : (10:ℝ)^11*1000001^3*(budgetTicks 3 packedA[q.val]!:ℝ) ≤ 968*(weightTicks q:ℝ)*(2:ℝ)^3222 := by exact_mod_cast b.2.2
  simp only [moment_eq,real_rowWeight]
  constructor
  · rw [div_le_iff₀ (by positivity)]
    exact b1.trans_eq (by ring)
  constructor
  · rw [←mul_div_assoc,div_le_iff₀ (by positivity)]
    calc
      _ ≤ 694*(weightTicks q:ℝ)*(2:ℝ)^2148/1000 := by linarith only [b2]
      _ = _ := by ring
  · rw [←mul_div_assoc,div_le_iff₀ (by positivity)]
    calc
      _ ≤ 968*(weightTicks q:ℝ)*(2:ℝ)^3222/(10:ℝ)^11 := by linarith only [b3]
      _ = _ := by ring

#print axioms moment_bounds_of_pass
end HopfSpec.QuadraticBudget
