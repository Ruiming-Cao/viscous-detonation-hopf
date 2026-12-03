import QuadraticDirectData
namespace HopfSpec.QuadraticDirect
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem directPart6_0 : ∀ k : Fin 8, rowOK ((2064+8*0+k.val)%2708) = true := by decide +kernel
theorem directPart6_1 : ∀ k : Fin 8, rowOK ((2064+8*1+k.val)%2708) = true := by decide +kernel
theorem directPart6_2 : ∀ k : Fin 8, rowOK ((2064+8*2+k.val)%2708) = true := by decide +kernel
theorem directPart6_3 : ∀ k : Fin 8, rowOK ((2064+8*3+k.val)%2708) = true := by decide +kernel
end HopfSpec.QuadraticDirect
