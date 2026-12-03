import Round2iRow25B1Grade0
import Round2iRow25B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial25_1 : initialCheck physical (table 25 1) 16 64=true := by decide +kernel
private theorem initDir25_1 : ∀ j,dirInitialCheck (table 25 1) (dir 25 1 j)=true := by decide +kernel
theorem checked25_1 : dualCheck physical (table 25 1) (dir 25 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 25 1 n=true ∧ ∀ j,cachedDir 25 1 j n=true := by
    fin_cases n
    · exact order25_1_0
    · exact order25_1_1
    · exact order25_1_2
    · exact order25_1_3
    · exact order25_1_4
    · exact order25_1_5
    · exact order25_1_6
    · exact order25_1_7
    · exact order25_1_8
    · exact order25_1_9
    · exact order25_1_10
    · exact order25_1_11
    · exact order25_1_12
    · exact order25_1_13
    · exact order25_1_14
    · exact order25_1_15
    · exact order25_1_16
    · exact order25_1_17
  apply assemble initial25_1
  · intro n; rw [←cachedBase_eq pSq25_1];exact (c n).1
  · intro j;refine ⟨initDir25_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq25_1 (dSq25_1 j)];exact (c n).2 j
#print axioms checked25_1
end HopfSpec.Round2iArc
