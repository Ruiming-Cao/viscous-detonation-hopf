import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart2_4 : ∀ k : Fin 8, rowOK ((688+8*4+k.val)%2708) = true := by decide +kernel
theorem directPart2_5 : ∀ k : Fin 8, rowOK ((688+8*5+k.val)%2708) = true := by decide +kernel
theorem directPart2_6 : ∀ k : Fin 8, rowOK ((688+8*6+k.val)%2708) = true := by decide +kernel
theorem directPart2_7 : ∀ k : Fin 8, rowOK ((688+8*7+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
