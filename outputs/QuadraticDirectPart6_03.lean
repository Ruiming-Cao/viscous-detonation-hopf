import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart6_12 : ∀ k : Fin 8, rowOK ((2064+8*12+k.val)%2708) = true := by decide +kernel
theorem directPart6_13 : ∀ k : Fin 8, rowOK ((2064+8*13+k.val)%2708) = true := by decide +kernel
theorem directPart6_14 : ∀ k : Fin 8, rowOK ((2064+8*14+k.val)%2708) = true := by decide +kernel
theorem directPart6_15 : ∀ k : Fin 8, rowOK ((2064+8*15+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
