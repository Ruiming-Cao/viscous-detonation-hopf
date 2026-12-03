import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart7_34 : ∀ k : Fin 8, rowOK ((2408+8*34+k.val)%2708) = true := by decide +kernel
theorem directPart7_35 : ∀ k : Fin 8, rowOK ((2408+8*35+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
