import Round2hTraceSum
namespace HopfSpec.Round2hTrace
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem centerSum16 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 16 k.val=true := by decide +kernel
theorem tangentSum16 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 16 k.val=true := by decide +kernel
theorem centerSum17 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 17 k.val=true := by decide +kernel
theorem tangentSum17 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 17 k.val=true := by decide +kernel
theorem centerSum18 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 18 k.val=true := by decide +kernel
theorem tangentSum18 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 18 k.val=true := by decide +kernel
theorem centerSum19 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 19 k.val=true := by decide +kernel
theorem tangentSum19 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 19 k.val=true := by decide +kernel
theorem centerSum20 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 20 k.val=true := by decide +kernel
theorem tangentSum20 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 20 k.val=true := by decide +kernel
theorem centerSum21 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 21 k.val=true := by decide +kernel
theorem tangentSum21 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 21 k.val=true := by decide +kernel
theorem centerSum22 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 22 k.val=true := by decide +kernel
theorem tangentSum22 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 22 k.val=true := by decide +kernel
theorem centerSum23 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 23 k.val=true := by decide +kernel
theorem tangentSum23 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 23 k.val=true := by decide +kernel
end HopfSpec.Round2hTrace
