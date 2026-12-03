import Round2iRow25B0Grade0
import Round2iRow25B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial25_0 : initialCheck physical (table 25 0) 16 64=true := by decide +kernel
private theorem initDir25_0 : ∀ j,dirInitialCheck (table 25 0) (dir 25 0 j)=true := by decide +kernel
theorem checked25_0 : dualCheck physical (table 25 0) (dir 25 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 25 0 n=true ∧ ∀ j,cachedDir 25 0 j n=true := by
    fin_cases n
    · exact order25_0_0
    · exact order25_0_1
    · exact order25_0_2
    · exact order25_0_3
    · exact order25_0_4
    · exact order25_0_5
    · exact order25_0_6
    · exact order25_0_7
    · exact order25_0_8
    · exact order25_0_9
    · exact order25_0_10
    · exact order25_0_11
    · exact order25_0_12
    · exact order25_0_13
    · exact order25_0_14
    · exact order25_0_15
    · exact order25_0_16
  apply assemble initial25_0
  · intro n; rw [←cachedBase_eq pSq25_0];exact (c n).1
  · intro j;refine ⟨initDir25_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq25_0 (dSq25_0 j)];exact (c n).2 j
#print axioms checked25_0
end HopfSpec.Round2iArc
