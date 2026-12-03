import Round2iRow03B1Grade0
import Round2iRow03B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial3_1 : initialCheck physical (table 3 1) 16 64=true := by decide +kernel
private theorem initDir3_1 : ∀ j,dirInitialCheck (table 3 1) (dir 3 1 j)=true := by decide +kernel
theorem checked3_1 : dualCheck physical (table 3 1) (dir 3 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 3 1 n=true ∧ ∀ j,cachedDir 3 1 j n=true := by
    fin_cases n
    · exact order3_1_0
    · exact order3_1_1
    · exact order3_1_2
    · exact order3_1_3
    · exact order3_1_4
    · exact order3_1_5
    · exact order3_1_6
    · exact order3_1_7
    · exact order3_1_8
    · exact order3_1_9
    · exact order3_1_10
    · exact order3_1_11
    · exact order3_1_12
    · exact order3_1_13
    · exact order3_1_14
    · exact order3_1_15
    · exact order3_1_16
    · exact order3_1_17
  apply assemble initial3_1
  · intro n; rw [←cachedBase_eq pSq3_1];exact (c n).1
  · intro j;refine ⟨initDir3_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq3_1 (dSq3_1 j)];exact (c n).2 j
#print axioms checked3_1
end HopfSpec.Round2iArc
