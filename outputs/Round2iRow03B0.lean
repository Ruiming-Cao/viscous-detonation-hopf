import Round2iRow03B0Grade0
import Round2iRow03B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial3_0 : initialCheck physical (table 3 0) 16 64=true := by decide +kernel
private theorem initDir3_0 : ∀ j,dirInitialCheck (table 3 0) (dir 3 0 j)=true := by decide +kernel
theorem checked3_0 : dualCheck physical (table 3 0) (dir 3 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 3 0 n=true ∧ ∀ j,cachedDir 3 0 j n=true := by
    fin_cases n
    · exact order3_0_0
    · exact order3_0_1
    · exact order3_0_2
    · exact order3_0_3
    · exact order3_0_4
    · exact order3_0_5
    · exact order3_0_6
    · exact order3_0_7
    · exact order3_0_8
    · exact order3_0_9
    · exact order3_0_10
    · exact order3_0_11
    · exact order3_0_12
    · exact order3_0_13
    · exact order3_0_14
    · exact order3_0_15
    · exact order3_0_16
  apply assemble initial3_0
  · intro n; rw [←cachedBase_eq pSq3_0];exact (c n).1
  · intro j;refine ⟨initDir3_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq3_0 (dSq3_0 j)];exact (c n).2 j
#print axioms checked3_0
end HopfSpec.Round2iArc
