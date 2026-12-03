import Round2iCache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem pSq18_0 : ∀ n : Fin 19, storedSquare 18 0 0 n = primalSquare 18 0 n := by decide +kernel
private theorem dSq18_0_0 : ∀ n : Fin 19, storedSquare 18 0 1 n = dirSquare 18 0 0 n := by decide +kernel
private theorem dSq18_0_1 : ∀ n : Fin 19, storedSquare 18 0 2 n = dirSquare 18 0 1 n := by decide +kernel
private theorem dSq18_0_2 : ∀ n : Fin 19, storedSquare 18 0 3 n = dirSquare 18 0 2 n := by decide +kernel
private theorem dSq18_0_3 : ∀ n : Fin 19, storedSquare 18 0 4 n = dirSquare 18 0 3 n := by decide +kernel
theorem dSq18_0 (j : Fin 4) : ∀ n : Fin 19, storedSquare 18 0 (j.val+1) n = dirSquare 18 0 j n := by
  fin_cases j
  · exact dSq18_0_0
  · exact dSq18_0_1
  · exact dSq18_0_2
  · exact dSq18_0_3
end HopfSpec.Round2iArc
