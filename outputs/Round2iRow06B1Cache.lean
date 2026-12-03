import Round2iCache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem pSq6_1 : ∀ n : Fin 19, storedSquare 6 1 0 n = primalSquare 6 1 n := by decide +kernel
private theorem dSq6_1_0 : ∀ n : Fin 19, storedSquare 6 1 1 n = dirSquare 6 1 0 n := by decide +kernel
private theorem dSq6_1_1 : ∀ n : Fin 19, storedSquare 6 1 2 n = dirSquare 6 1 1 n := by decide +kernel
private theorem dSq6_1_2 : ∀ n : Fin 19, storedSquare 6 1 3 n = dirSquare 6 1 2 n := by decide +kernel
private theorem dSq6_1_3 : ∀ n : Fin 19, storedSquare 6 1 4 n = dirSquare 6 1 3 n := by decide +kernel
theorem dSq6_1 (j : Fin 4) : ∀ n : Fin 19, storedSquare 6 1 (j.val+1) n = dirSquare 6 1 j n := by
  fin_cases j
  · exact dSq6_1_0
  · exact dSq6_1_1
  · exact dSq6_1_2
  · exact dSq6_1_3
end HopfSpec.Round2iArc
