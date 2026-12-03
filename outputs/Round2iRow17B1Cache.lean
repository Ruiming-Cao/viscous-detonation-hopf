import Round2iCache
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem pSq17_1 : ∀ n : Fin 19, storedSquare 17 1 0 n = primalSquare 17 1 n := by decide +kernel
private theorem dSq17_1_0 : ∀ n : Fin 19, storedSquare 17 1 1 n = dirSquare 17 1 0 n := by decide +kernel
private theorem dSq17_1_1 : ∀ n : Fin 19, storedSquare 17 1 2 n = dirSquare 17 1 1 n := by decide +kernel
private theorem dSq17_1_2 : ∀ n : Fin 19, storedSquare 17 1 3 n = dirSquare 17 1 2 n := by decide +kernel
private theorem dSq17_1_3 : ∀ n : Fin 19, storedSquare 17 1 4 n = dirSquare 17 1 3 n := by decide +kernel
theorem dSq17_1 (j : Fin 4) : ∀ n : Fin 19, storedSquare 17 1 (j.val+1) n = dirSquare 17 1 j n := by
  fin_cases j
  · exact dSq17_1_0
  · exact dSq17_1_1
  · exact dSq17_1_2
  · exact dSq17_1_3
end HopfSpec.Round2iArc
