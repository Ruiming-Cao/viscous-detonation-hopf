import MatchingGainArithmetic

namespace HopfSpec.FrozenMatching
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem gainGroup7 (b : Fin 43) : ∀ k : Fin 8,
    gainPass ((2408+8*b.val+k.val)%2708) = true := by
  fin_cases b <;> decide +kernel

end HopfSpec.FrozenMatching
