import MatchingRowArithmetic

namespace HopfSpec.FrozenMatching
set_option maxRecDepth 32768
set_option maxHeartbeats 0

/-- Each kernel comparison here covers eight complete output rows. -/
theorem rowGroup4 (b : Fin 43) : ∀ k : Fin 8,
    rowPass ((1376+8*b.val+k.val)%2708) = true := by
  fin_cases b <;> decide +kernel

end HopfSpec.FrozenMatching
