import Round2hTraceSum
namespace HopfSpec.Round2hTrace
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem centerSum0 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 0 k.val=true := by decide +kernel
theorem tangentSum0 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 0 k.val=true := by decide +kernel
theorem centerSum1 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 1 k.val=true := by decide +kernel
theorem tangentSum1 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 1 k.val=true := by decide +kernel
theorem centerSum2 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 2 k.val=true := by decide +kernel
theorem tangentSum2 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 2 k.val=true := by decide +kernel
theorem centerSum3 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 3 k.val=true := by decide +kernel
theorem tangentSum3 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 3 k.val=true := by decide +kernel
theorem centerSum4 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 4 k.val=true := by decide +kernel
theorem tangentSum4 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 4 k.val=true := by decide +kernel
theorem centerSum5 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 5 k.val=true := by decide +kernel
theorem tangentSum5 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 5 k.val=true := by decide +kernel
theorem centerSum6 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 6 k.val=true := by decide +kernel
theorem tangentSum6 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 6 k.val=true := by decide +kernel
theorem centerSum7 : ∀ k : Fin 4, sumPass centerRows centerCoeffs 22 7 k.val=true := by decide +kernel
theorem tangentSum7 : ∀ k : Fin 20, sumPass tangentRows tangentCoeffs 18 7 k.val=true := by decide +kernel
end HopfSpec.Round2hTrace
