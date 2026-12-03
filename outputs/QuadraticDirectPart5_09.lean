import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart5_36 : ∀ k : Fin 8, rowOK ((1720+8*36+k.val)%2708) = true := by decide +kernel
theorem directPart5_37 : ∀ k : Fin 8, rowOK ((1720+8*37+k.val)%2708) = true := by decide +kernel
theorem directPart5_38 : ∀ k : Fin 8, rowOK ((1720+8*38+k.val)%2708) = true := by decide +kernel
theorem directPart5_39 : ∀ k : Fin 8, rowOK ((1720+8*39+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
