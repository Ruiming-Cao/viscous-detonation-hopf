import Round2iRow06B0Grade0
import Round2iRow06B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial6_0 : initialCheck physical (table 6 0) 16 64=true := by decide +kernel
private theorem initDir6_0 : ∀ j,dirInitialCheck (table 6 0) (dir 6 0 j)=true := by decide +kernel
theorem checked6_0 : dualCheck physical (table 6 0) (dir 6 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 6 0 n=true ∧ ∀ j,cachedDir 6 0 j n=true := by
    fin_cases n
    · exact order6_0_0
    · exact order6_0_1
    · exact order6_0_2
    · exact order6_0_3
    · exact order6_0_4
    · exact order6_0_5
    · exact order6_0_6
    · exact order6_0_7
    · exact order6_0_8
    · exact order6_0_9
    · exact order6_0_10
    · exact order6_0_11
    · exact order6_0_12
    · exact order6_0_13
    · exact order6_0_14
    · exact order6_0_15
    · exact order6_0_16
  apply assemble initial6_0
  · intro n; rw [←cachedBase_eq pSq6_0];exact (c n).1
  · intro j;refine ⟨initDir6_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq6_0 (dSq6_0 j)];exact (c n).2 j
#print axioms checked6_0
end HopfSpec.Round2iArc
