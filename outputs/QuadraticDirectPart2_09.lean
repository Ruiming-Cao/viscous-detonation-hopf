import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart2_36 : ∀ k : Fin 8, rowOK ((688+8*36+k.val)%2708) = true := by decide +kernel
theorem directPart2_37 : ∀ k : Fin 8, rowOK ((688+8*37+k.val)%2708) = true := by decide +kernel
theorem directPart2_38 : ∀ k : Fin 8, rowOK ((688+8*38+k.val)%2708) = true := by decide +kernel
theorem directPart2_39 : ∀ k : Fin 8, rowOK ((688+8*39+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
