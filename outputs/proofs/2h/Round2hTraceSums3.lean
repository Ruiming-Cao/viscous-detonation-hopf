import Round2hTraceSum
namespace HopfSpec.Round2hTrace
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem centerSum24 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 24 k.val=true := by decide +kernel
theorem tangentSum24 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 24 k.val=true := by decide +kernel
theorem centerSum25 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 25 k.val=true := by decide +kernel
theorem tangentSum25 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 25 k.val=true := by decide +kernel
theorem centerSum26 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 26 k.val=true := by decide +kernel
theorem tangentSum26 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 26 k.val=true := by decide +kernel
theorem centerSum27 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 27 k.val=true := by decide +kernel
theorem tangentSum27 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 27 k.val=true := by decide +kernel
theorem centerSum28 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 28 k.val=true := by decide +kernel
theorem tangentSum28 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 28 k.val=true := by decide +kernel
theorem centerSum29 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 29 k.val=true := by decide +kernel
theorem tangentSum29 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 29 k.val=true := by decide +kernel
theorem centerSum30 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 30 k.val=true := by decide +kernel
theorem tangentSum30 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 30 k.val=true := by decide +kernel
theorem centerSum31 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 31 k.val=true := by decide +kernel
theorem tangentSum31 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 31 k.val=true := by decide +kernel
end HopfSpec.Round2hTrace
