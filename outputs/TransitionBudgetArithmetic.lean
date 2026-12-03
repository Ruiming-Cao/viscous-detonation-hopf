import MatchingRowArithmetic

namespace HopfSpec.TransitionBudget
open FrozenMatching

def inputWord (row i k : Nat) : Nat := absTicks ((row >>> (64*(1410+4*i+k))) % 2^64)
def rowMagnitude (row i : Nat) : Nat :=
  inputWord row i 0 + inputWord row i 1 + inputWord row i 2 + inputWord row i 3
def inputWeight (i : Nat) := absTicks packedWeights[352+i]!
def squareScale : Nat := 1000001
def blockBudget (power row n : Nat) := accumulate (fun i =>
  rowMagnitude row i * (inputWeight i)^power) n

def test (q n gain sq : Nat) : Bool :=
  let r := packedA[q]!
  let w := absTicks packedWeights[q/4]!
  decide (blockBudget 1 r n ≤ gain*w*2^1074 ∧
    10^6*squareScale^2*blockBudget 2 r n ≤ sq*w*2^2148)
def rowPass (q : Nat) := test q 32 86 132 && test q 48 129 747
end HopfSpec.TransitionBudget
