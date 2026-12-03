import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart2_12 : ∀ k : Fin 8, rowOK ((688+8*12+k.val)%2708) = true := by decide +kernel
theorem directPart2_13 : ∀ k : Fin 8, rowOK ((688+8*13+k.val)%2708) = true := by decide +kernel
theorem directPart2_14 : ∀ k : Fin 8, rowOK ((688+8*14+k.val)%2708) = true := by decide +kernel
theorem directPart2_15 : ∀ k : Fin 8, rowOK ((688+8*15+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
