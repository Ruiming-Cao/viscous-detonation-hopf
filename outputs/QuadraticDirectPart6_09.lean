import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart6_36 : ∀ k : Fin 8, rowOK ((2064+8*36+k.val)%2708) = true := by decide +kernel
theorem directPart6_37 : ∀ k : Fin 8, rowOK ((2064+8*37+k.val)%2708) = true := by decide +kernel
theorem directPart6_38 : ∀ k : Fin 8, rowOK ((2064+8*38+k.val)%2708) = true := by decide +kernel
theorem directPart6_39 : ∀ k : Fin 8, rowOK ((2064+8*39+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
