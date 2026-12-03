import Round2iRow13B0Grade0
import Round2iRow13B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial13_0 : initialCheck physical (table 13 0) 16 64=true := by decide +kernel
private theorem initDir13_0 : ∀ j,dirInitialCheck (table 13 0) (dir 13 0 j)=true := by decide +kernel
theorem checked13_0 : dualCheck physical (table 13 0) (dir 13 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 13 0 n=true ∧ ∀ j,cachedDir 13 0 j n=true := by
    fin_cases n
    · exact order13_0_0
    · exact order13_0_1
    · exact order13_0_2
    · exact order13_0_3
    · exact order13_0_4
    · exact order13_0_5
    · exact order13_0_6
    · exact order13_0_7
    · exact order13_0_8
    · exact order13_0_9
    · exact order13_0_10
    · exact order13_0_11
    · exact order13_0_12
    · exact order13_0_13
    · exact order13_0_14
    · exact order13_0_15
    · exact order13_0_16
  apply assemble initial13_0
  · intro n; rw [←cachedBase_eq pSq13_0];exact (c n).1
  · intro j;refine ⟨initDir13_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq13_0 (dSq13_0 j)];exact (c n).2 j
#print axioms checked13_0
end HopfSpec.Round2iArc
