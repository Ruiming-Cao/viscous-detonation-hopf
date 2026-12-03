import Round2iCache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem pSq12_0 : ∀ n : Fin 19, storedSquare 12 0 0 n = primalSquare 12 0 n := by decide +kernel
private theorem dSq12_0_0 : ∀ n : Fin 19, storedSquare 12 0 1 n = dirSquare 12 0 0 n := by decide +kernel
private theorem dSq12_0_1 : ∀ n : Fin 19, storedSquare 12 0 2 n = dirSquare 12 0 1 n := by decide +kernel
private theorem dSq12_0_2 : ∀ n : Fin 19, storedSquare 12 0 3 n = dirSquare 12 0 2 n := by decide +kernel
private theorem dSq12_0_3 : ∀ n : Fin 19, storedSquare 12 0 4 n = dirSquare 12 0 3 n := by decide +kernel
theorem dSq12_0 (j : Fin 4) : ∀ n : Fin 19, storedSquare 12 0 (j.val+1) n = dirSquare 12 0 j n := by
  fin_cases j
  · exact dSq12_0_0
  · exact dSq12_0_1
  · exact dSq12_0_2
  · exact dSq12_0_3
end HopfSpec.Round2iArc
