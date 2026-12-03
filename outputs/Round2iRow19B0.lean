import Round2iRow19B0Grade0
import Round2iRow19B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial19_0 : initialCheck physical (table 19 0) 16 64=true := by decide +kernel
private theorem initDir19_0 : ∀ j,dirInitialCheck (table 19 0) (dir 19 0 j)=true := by decide +kernel
theorem checked19_0 : dualCheck physical (table 19 0) (dir 19 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 19 0 n=true ∧ ∀ j,cachedDir 19 0 j n=true := by
    fin_cases n
    · exact order19_0_0
    · exact order19_0_1
    · exact order19_0_2
    · exact order19_0_3
    · exact order19_0_4
    · exact order19_0_5
    · exact order19_0_6
    · exact order19_0_7
    · exact order19_0_8
    · exact order19_0_9
    · exact order19_0_10
    · exact order19_0_11
    · exact order19_0_12
    · exact order19_0_13
    · exact order19_0_14
    · exact order19_0_15
    · exact order19_0_16
  apply assemble initial19_0
  · intro n; rw [←cachedBase_eq pSq19_0];exact (c n).1
  · intro j;refine ⟨initDir19_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq19_0 (dSq19_0 j)];exact (c n).2 j
#print axioms checked19_0
end HopfSpec.Round2iArc
