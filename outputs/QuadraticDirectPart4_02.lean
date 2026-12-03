import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart4_8 : ∀ k : Fin 8, rowOK ((1376+8*8+k.val)%2708) = true := by decide +kernel
theorem directPart4_9 : ∀ k : Fin 8, rowOK ((1376+8*9+k.val)%2708) = true := by decide +kernel
theorem directPart4_10 : ∀ k : Fin 8, rowOK ((1376+8*10+k.val)%2708) = true := by decide +kernel
theorem directPart4_11 : ∀ k : Fin 8, rowOK ((1376+8*11+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
