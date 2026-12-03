import Round2iRow16B0Grade0
import Round2iRow16B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial16_0 : initialCheck physical (table 16 0) 16 64=true := by decide +kernel
private theorem initDir16_0 : ∀ j,dirInitialCheck (table 16 0) (dir 16 0 j)=true := by decide +kernel
theorem checked16_0 : dualCheck physical (table 16 0) (dir 16 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 16 0 n=true ∧ ∀ j,cachedDir 16 0 j n=true := by
    fin_cases n
    · exact order16_0_0
    · exact order16_0_1
    · exact order16_0_2
    · exact order16_0_3
    · exact order16_0_4
    · exact order16_0_5
    · exact order16_0_6
    · exact order16_0_7
    · exact order16_0_8
    · exact order16_0_9
    · exact order16_0_10
    · exact order16_0_11
    · exact order16_0_12
    · exact order16_0_13
    · exact order16_0_14
    · exact order16_0_15
    · exact order16_0_16
  apply assemble initial16_0
  · intro n; rw [←cachedBase_eq pSq16_0];exact (c n).1
  · intro j;refine ⟨initDir16_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq16_0 (dSq16_0 j)];exact (c n).2 j
#print axioms checked16_0
end HopfSpec.Round2iArc
