import Round2iRow19B1Grade0
import Round2iRow19B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial19_1 : initialCheck physical (table 19 1) 16 64=true := by decide +kernel
private theorem initDir19_1 : ∀ j,dirInitialCheck (table 19 1) (dir 19 1 j)=true := by decide +kernel
theorem checked19_1 : dualCheck physical (table 19 1) (dir 19 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 19 1 n=true ∧ ∀ j,cachedDir 19 1 j n=true := by
    fin_cases n
    · exact order19_1_0
    · exact order19_1_1
    · exact order19_1_2
    · exact order19_1_3
    · exact order19_1_4
    · exact order19_1_5
    · exact order19_1_6
    · exact order19_1_7
    · exact order19_1_8
    · exact order19_1_9
    · exact order19_1_10
    · exact order19_1_11
    · exact order19_1_12
    · exact order19_1_13
    · exact order19_1_14
    · exact order19_1_15
    · exact order19_1_16
    · exact order19_1_17
  apply assemble initial19_1
  · intro n; rw [←cachedBase_eq pSq19_1];exact (c n).1
  · intro j;refine ⟨initDir19_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq19_1 (dSq19_1 j)];exact (c n).2 j
#print axioms checked19_1
end HopfSpec.Round2iArc
