import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart7_38 : ∀ k : Fin 8, rowOK ((2408+8*38+k.val)%2708) = true := by decide +kernel
theorem directPart7_39 : ∀ k : Fin 8, rowOK ((2408+8*39+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
