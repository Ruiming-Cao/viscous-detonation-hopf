import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart7_20 : ∀ k : Fin 8, rowOK ((2408+8*20+k.val)%2708) = true := by decide +kernel
theorem directPart7_21 : ∀ k : Fin 8, rowOK ((2408+8*21+k.val)%2708) = true := by decide +kernel
theorem directPart7_22 : ∀ k : Fin 8, rowOK ((2408+8*22+k.val)%2708) = true := by decide +kernel
theorem directPart7_23 : ∀ k : Fin 8, rowOK ((2408+8*23+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
