import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart7_8 : ∀ k : Fin 8, rowOK ((2408+8*8+k.val)%2708) = true := by decide +kernel
theorem directPart7_9 : ∀ k : Fin 8, rowOK ((2408+8*9+k.val)%2708) = true := by decide +kernel
theorem directPart7_10 : ∀ k : Fin 8, rowOK ((2408+8*10+k.val)%2708) = true := by decide +kernel
theorem directPart7_11 : ∀ k : Fin 8, rowOK ((2408+8*11+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
