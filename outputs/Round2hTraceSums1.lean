import Round2hTraceSum
namespace HopfSpec.Round2hTrace
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem centerSum8 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 8 k.val=true := by decide +kernel
theorem tangentSum8 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 8 k.val=true := by decide +kernel
theorem centerSum9 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 9 k.val=true := by decide +kernel
theorem tangentSum9 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 9 k.val=true := by decide +kernel
theorem centerSum10 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 10 k.val=true := by decide +kernel
theorem tangentSum10 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 10 k.val=true := by decide +kernel
theorem centerSum11 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 11 k.val=true := by decide +kernel
theorem tangentSum11 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 11 k.val=true := by decide +kernel
theorem centerSum12 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 12 k.val=true := by decide +kernel
theorem tangentSum12 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 12 k.val=true := by decide +kernel
theorem centerSum13 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 13 k.val=true := by decide +kernel
theorem tangentSum13 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 13 k.val=true := by decide +kernel
theorem centerSum14 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 14 k.val=true := by decide +kernel
theorem tangentSum14 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 14 k.val=true := by decide +kernel
theorem centerSum15 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 15 k.val=true := by decide +kernel
theorem tangentSum15 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 15 k.val=true := by decide +kernel
end HopfSpec.Round2hTrace
