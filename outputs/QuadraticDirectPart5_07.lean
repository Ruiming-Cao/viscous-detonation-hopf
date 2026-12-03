import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart5_28 : ∀ k : Fin 8, rowOK ((1720+8*28+k.val)%2708) = true := by decide +kernel
theorem directPart5_29 : ∀ k : Fin 8, rowOK ((1720+8*29+k.val)%2708) = true := by decide +kernel
theorem directPart5_30 : ∀ k : Fin 8, rowOK ((1720+8*30+k.val)%2708) = true := by decide +kernel
theorem directPart5_31 : ∀ k : Fin 8, rowOK ((1720+8*31+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
