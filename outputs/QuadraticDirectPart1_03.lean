import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart1_12 : ∀ k : Fin 8, rowOK ((344+8*12+k.val)%2708) = true := by decide +kernel
theorem directPart1_13 : ∀ k : Fin 8, rowOK ((344+8*13+k.val)%2708) = true := by decide +kernel
theorem directPart1_14 : ∀ k : Fin 8, rowOK ((344+8*14+k.val)%2708) = true := by decide +kernel
theorem directPart1_15 : ∀ k : Fin 8, rowOK ((344+8*15+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
