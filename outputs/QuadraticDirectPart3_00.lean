import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart3_0 : ∀ k : Fin 8, rowOK ((1032+8*0+k.val)%2708) = true := by decide +kernel
theorem directPart3_1 : ∀ k : Fin 8, rowOK ((1032+8*1+k.val)%2708) = true := by decide +kernel
theorem directPart3_2 : ∀ k : Fin 8, rowOK ((1032+8*2+k.val)%2708) = true := by decide +kernel
theorem directPart3_3 : ∀ k : Fin 8, rowOK ((1032+8*3+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
