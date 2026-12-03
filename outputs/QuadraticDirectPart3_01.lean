import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart3_4 : ∀ k : Fin 8, rowOK ((1032+8*4+k.val)%2708) = true := by decide +kernel
theorem directPart3_5 : ∀ k : Fin 8, rowOK ((1032+8*5+k.val)%2708) = true := by decide +kernel
theorem directPart3_6 : ∀ k : Fin 8, rowOK ((1032+8*6+k.val)%2708) = true := by decide +kernel
theorem directPart3_7 : ∀ k : Fin 8, rowOK ((1032+8*7+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
