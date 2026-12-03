import TransitionBudget64Arithmetic

namespace HopfSpec.TransitionBudget64
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem budgetGroup4 (b : Fin 43) : ∀ k : Fin 8,
    rowPass ((1376+8*b.val+k.val)%2708) = true := by
  fin_cases b <;> decide +kernel

end HopfSpec.TransitionBudget64


