import TransitionBudgetArithmetic

namespace HopfSpec.QuadraticBudget
open FrozenMatching TransitionBudget

def budgetTicks (p row : Nat) := accumulate (fun i =>
  rowMagnitude row (64+i) * (inputWeight (64+i))^p) 48

def rowPass (q : Nat) : Bool :=
  let row := packedA[q]!
  let w := absTicks packedWeights[q/4]!
  decide (budgetTicks 1 row ≤ 129*w*2^1074 ∧
    1000*1000001^2*budgetTicks 2 row ≤ 694*w*2^2148 ∧
    10^11*1000001^3*budgetTicks 3 row ≤ 968*w*2^3222)
end HopfSpec.QuadraticBudget
