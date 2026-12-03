import Round2iRow06B1Grade0
import Round2iRow06B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial6_1 : initialCheck physical (table 6 1) 16 64=true := by decide +kernel
private theorem initDir6_1 : ∀ j,dirInitialCheck (table 6 1) (dir 6 1 j)=true := by decide +kernel
theorem checked6_1 : dualCheck physical (table 6 1) (dir 6 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 6 1 n=true ∧ ∀ j,cachedDir 6 1 j n=true := by
    fin_cases n
    · exact order6_1_0
    · exact order6_1_1
    · exact order6_1_2
    · exact order6_1_3
    · exact order6_1_4
    · exact order6_1_5
    · exact order6_1_6
    · exact order6_1_7
    · exact order6_1_8
    · exact order6_1_9
    · exact order6_1_10
    · exact order6_1_11
    · exact order6_1_12
    · exact order6_1_13
    · exact order6_1_14
    · exact order6_1_15
    · exact order6_1_16
    · exact order6_1_17
  apply assemble initial6_1
  · intro n; rw [←cachedBase_eq pSq6_1];exact (c n).1
  · intro j;refine ⟨initDir6_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq6_1 (dSq6_1 j)];exact (c n).2 j
#print axioms checked6_1
end HopfSpec.Round2iArc
