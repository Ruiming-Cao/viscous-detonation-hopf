import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart0_16 : ∀ k : Fin 8, rowOK ((0+8*16+k.val)%2708) = true := by decide +kernel
theorem directPart0_17 : ∀ k : Fin 8, rowOK ((0+8*17+k.val)%2708) = true := by decide +kernel
theorem directPart0_18 : ∀ k : Fin 8, rowOK ((0+8*18+k.val)%2708) = true := by decide +kernel
theorem directPart0_19 : ∀ k : Fin 8, rowOK ((0+8*19+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
