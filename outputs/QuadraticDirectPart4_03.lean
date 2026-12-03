import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart4_12 : ∀ k : Fin 8, rowOK ((1376+8*12+k.val)%2708) = true := by decide +kernel
theorem directPart4_13 : ∀ k : Fin 8, rowOK ((1376+8*13+k.val)%2708) = true := by decide +kernel
theorem directPart4_14 : ∀ k : Fin 8, rowOK ((1376+8*14+k.val)%2708) = true := by decide +kernel
theorem directPart4_15 : ∀ k : Fin 8, rowOK ((1376+8*15+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
