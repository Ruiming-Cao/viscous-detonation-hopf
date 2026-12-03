import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart3_32 : ∀ k : Fin 8, rowOK ((1032+8*32+k.val)%2708) = true := by decide +kernel
theorem directPart3_33 : ∀ k : Fin 8, rowOK ((1032+8*33+k.val)%2708) = true := by decide +kernel
theorem directPart3_34 : ∀ k : Fin 8, rowOK ((1032+8*34+k.val)%2708) = true := by decide +kernel
theorem directPart3_35 : ∀ k : Fin 8, rowOK ((1032+8*35+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
