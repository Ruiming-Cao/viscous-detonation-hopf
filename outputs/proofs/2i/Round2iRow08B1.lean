import Round2iRow08B1Grade0
import Round2iRow08B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial8_1 : initialCheck physical (table 8 1) 16 64=true := by decide +kernel
private theorem initDir8_1 : ∀ j,dirInitialCheck (table 8 1) (dir 8 1 j)=true := by decide +kernel
theorem checked8_1 : dualCheck physical (table 8 1) (dir 8 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 8 1 n=true ∧ ∀ j,cachedDir 8 1 j n=true := by
    fin_cases n
    · exact order8_1_0
    · exact order8_1_1
    · exact order8_1_2
    · exact order8_1_3
    · exact order8_1_4
    · exact order8_1_5
    · exact order8_1_6
    · exact order8_1_7
    · exact order8_1_8
    · exact order8_1_9
    · exact order8_1_10
    · exact order8_1_11
    · exact order8_1_12
    · exact order8_1_13
    · exact order8_1_14
    · exact order8_1_15
    · exact order8_1_16
    · exact order8_1_17
  apply assemble initial8_1
  · intro n; rw [←cachedBase_eq pSq8_1];exact (c n).1
  · intro j;refine ⟨initDir8_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq8_1 (dSq8_1 j)];exact (c n).2 j
#print axioms checked8_1
end HopfSpec.Round2iArc
