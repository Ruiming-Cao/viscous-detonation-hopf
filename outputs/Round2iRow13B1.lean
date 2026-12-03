import Round2iRow13B1Grade0
import Round2iRow13B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial13_1 : initialCheck physical (table 13 1) 16 64=true := by decide +kernel
private theorem initDir13_1 : ∀ j,dirInitialCheck (table 13 1) (dir 13 1 j)=true := by decide +kernel
theorem checked13_1 : dualCheck physical (table 13 1) (dir 13 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 13 1 n=true ∧ ∀ j,cachedDir 13 1 j n=true := by
    fin_cases n
    · exact order13_1_0
    · exact order13_1_1
    · exact order13_1_2
    · exact order13_1_3
    · exact order13_1_4
    · exact order13_1_5
    · exact order13_1_6
    · exact order13_1_7
    · exact order13_1_8
    · exact order13_1_9
    · exact order13_1_10
    · exact order13_1_11
    · exact order13_1_12
    · exact order13_1_13
    · exact order13_1_14
    · exact order13_1_15
    · exact order13_1_16
    · exact order13_1_17
  apply assemble initial13_1
  · intro n; rw [←cachedBase_eq pSq13_1];exact (c n).1
  · intro j;refine ⟨initDir13_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq13_1 (dSq13_1 j)];exact (c n).2 j
#print axioms checked13_1
end HopfSpec.Round2iArc
