import Round2iRow16B1Grade0
import Round2iRow16B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial16_1 : initialCheck physical (table 16 1) 16 64=true := by decide +kernel
private theorem initDir16_1 : ∀ j,dirInitialCheck (table 16 1) (dir 16 1 j)=true := by decide +kernel
theorem checked16_1 : dualCheck physical (table 16 1) (dir 16 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 16 1 n=true ∧ ∀ j,cachedDir 16 1 j n=true := by
    fin_cases n
    · exact order16_1_0
    · exact order16_1_1
    · exact order16_1_2
    · exact order16_1_3
    · exact order16_1_4
    · exact order16_1_5
    · exact order16_1_6
    · exact order16_1_7
    · exact order16_1_8
    · exact order16_1_9
    · exact order16_1_10
    · exact order16_1_11
    · exact order16_1_12
    · exact order16_1_13
    · exact order16_1_14
    · exact order16_1_15
    · exact order16_1_16
    · exact order16_1_17
  apply assemble initial16_1
  · intro n; rw [←cachedBase_eq pSq16_1];exact (c n).1
  · intro j;refine ⟨initDir16_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq16_1 (dSq16_1 j)];exact (c n).2 j
#print axioms checked16_1
end HopfSpec.Round2iArc
