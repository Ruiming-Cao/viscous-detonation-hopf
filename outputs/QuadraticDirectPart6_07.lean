import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart6_28 : ∀ k : Fin 8, rowOK ((2064+8*28+k.val)%2708) = true := by decide +kernel
theorem directPart6_29 : ∀ k : Fin 8, rowOK ((2064+8*29+k.val)%2708) = true := by decide +kernel
theorem directPart6_30 : ∀ k : Fin 8, rowOK ((2064+8*30+k.val)%2708) = true := by decide +kernel
theorem directPart6_31 : ∀ k : Fin 8, rowOK ((2064+8*31+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
