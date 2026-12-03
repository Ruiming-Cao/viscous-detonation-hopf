import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart1_32 : ∀ k : Fin 8, rowOK ((344+8*32+k.val)%2708) = true := by decide +kernel
theorem directPart1_33 : ∀ k : Fin 8, rowOK ((344+8*33+k.val)%2708) = true := by decide +kernel
theorem directPart1_34 : ∀ k : Fin 8, rowOK ((344+8*34+k.val)%2708) = true := by decide +kernel
theorem directPart1_35 : ∀ k : Fin 8, rowOK ((344+8*35+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
