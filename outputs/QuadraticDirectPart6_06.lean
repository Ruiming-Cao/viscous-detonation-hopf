import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart6_24 : ∀ k : Fin 8, rowOK ((2064+8*24+k.val)%2708) = true := by decide +kernel
theorem directPart6_25 : ∀ k : Fin 8, rowOK ((2064+8*25+k.val)%2708) = true := by decide +kernel
theorem directPart6_26 : ∀ k : Fin 8, rowOK ((2064+8*26+k.val)%2708) = true := by decide +kernel
theorem directPart6_27 : ∀ k : Fin 8, rowOK ((2064+8*27+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
