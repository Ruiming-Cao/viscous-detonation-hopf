import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart5_16 : ∀ k : Fin 8, rowOK ((1720+8*16+k.val)%2708) = true := by decide +kernel
theorem directPart5_17 : ∀ k : Fin 8, rowOK ((1720+8*17+k.val)%2708) = true := by decide +kernel
theorem directPart5_18 : ∀ k : Fin 8, rowOK ((1720+8*18+k.val)%2708) = true := by decide +kernel
theorem directPart5_19 : ∀ k : Fin 8, rowOK ((1720+8*19+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
