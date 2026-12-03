import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart2_40 : ∀ k : Fin 8, rowOK ((688+8*40+k.val)%2708) = true := by decide +kernel
theorem directPart2_41 : ∀ k : Fin 8, rowOK ((688+8*41+k.val)%2708) = true := by decide +kernel
theorem directPart2_42 : ∀ k : Fin 8, rowOK ((688+8*42+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
