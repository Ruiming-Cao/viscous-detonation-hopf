import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart5_32 : ∀ k : Fin 8, rowOK ((1720+8*32+k.val)%2708) = true := by decide +kernel
theorem directPart5_33 : ∀ k : Fin 8, rowOK ((1720+8*33+k.val)%2708) = true := by decide +kernel
theorem directPart5_34 : ∀ k : Fin 8, rowOK ((1720+8*34+k.val)%2708) = true := by decide +kernel
theorem directPart5_35 : ∀ k : Fin 8, rowOK ((1720+8*35+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
