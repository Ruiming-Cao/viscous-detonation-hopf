import MatchingFrozenData
import MatchingInputCaps

open scoped BigOperators
namespace HopfSpec.FrozenMatching
open LeftArc.WeightedBatch

def accumulate (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => accumulate f n + f n

theorem accumulate_eq (f : Nat → Nat) (n : Nat) :
    accumulate f n = ∑ i : Fin n, f i.val := by
  induction n with
  | zero => simp [accumulate]
  | succ n ih => rw [Fin.sum_univ_castSucc]; simp [accumulate,ih]

def inputTerm (row : Nat) (i : Nat) (k : Fin 4) : Nat :=
  absTicks ((row >>> (64*(2+4*i+k.val))) % 2^64) *
    radiusCapNat ⟨i%352,Nat.mod_lt _ (by decide)⟩ k

def rowBound (row : Nat) : Nat := accumulate (fun i =>
  inputTerm row i 0 + inputTerm row i 1 + inputTerm row i 2 + inputTerm row i 3) 352

def rowPass (q : Nat) : Bool := decide (100000*rowBound packedA[q]! ≤
  22207*absTicks packedWeights[q/4]!*2^210)

end HopfSpec.FrozenMatching
