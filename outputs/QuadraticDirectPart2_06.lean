import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart2_24 : ∀ k : Fin 8, rowOK ((688+8*24+k.val)%2708) = true := by decide +kernel
theorem directPart2_25 : ∀ k : Fin 8, rowOK ((688+8*25+k.val)%2708) = true := by decide +kernel
theorem directPart2_26 : ∀ k : Fin 8, rowOK ((688+8*26+k.val)%2708) = true := by decide +kernel
theorem directPart2_27 : ∀ k : Fin 8, rowOK ((688+8*27+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
