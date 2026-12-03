import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart3_12 : ∀ k : Fin 8, rowOK ((1032+8*12+k.val)%2708) = true := by decide +kernel
theorem directPart3_13 : ∀ k : Fin 8, rowOK ((1032+8*13+k.val)%2708) = true := by decide +kernel
theorem directPart3_14 : ∀ k : Fin 8, rowOK ((1032+8*14+k.val)%2708) = true := by decide +kernel
theorem directPart3_15 : ∀ k : Fin 8, rowOK ((1032+8*15+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
