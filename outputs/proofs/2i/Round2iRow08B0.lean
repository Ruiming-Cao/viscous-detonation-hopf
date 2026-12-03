import Round2iRow08B0Grade0
import Round2iRow08B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial8_0 : initialCheck physical (table 8 0) 16 64=true := by decide +kernel
private theorem initDir8_0 : ∀ j,dirInitialCheck (table 8 0) (dir 8 0 j)=true := by decide +kernel
theorem checked8_0 : dualCheck physical (table 8 0) (dir 8 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 8 0 n=true ∧ ∀ j,cachedDir 8 0 j n=true := by
    fin_cases n
    · exact order8_0_0
    · exact order8_0_1
    · exact order8_0_2
    · exact order8_0_3
    · exact order8_0_4
    · exact order8_0_5
    · exact order8_0_6
    · exact order8_0_7
    · exact order8_0_8
    · exact order8_0_9
    · exact order8_0_10
    · exact order8_0_11
    · exact order8_0_12
    · exact order8_0_13
    · exact order8_0_14
    · exact order8_0_15
    · exact order8_0_16
  apply assemble initial8_0
  · intro n; rw [←cachedBase_eq pSq8_0];exact (c n).1
  · intro j;refine ⟨initDir8_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq8_0 (dSq8_0 j)];exact (c n).2 j
#print axioms checked8_0
end HopfSpec.Round2iArc
