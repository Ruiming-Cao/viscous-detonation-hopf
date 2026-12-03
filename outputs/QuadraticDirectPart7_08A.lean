import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart7_32 : ∀ k : Fin 8, rowOK ((2408+8*32+k.val)%2708) = true := by decide +kernel
theorem directPart7_33 : ∀ k : Fin 8, rowOK ((2408+8*33+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
