import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart5_20 : ∀ k : Fin 8, rowOK ((1720+8*20+k.val)%2708) = true := by decide +kernel
theorem directPart5_21 : ∀ k : Fin 8, rowOK ((1720+8*21+k.val)%2708) = true := by decide +kernel
theorem directPart5_22 : ∀ k : Fin 8, rowOK ((1720+8*22+k.val)%2708) = true := by decide +kernel
theorem directPart5_23 : ∀ k : Fin 8, rowOK ((1720+8*23+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
