import Round2iRow14B1Grade0
import Round2iRow14B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial14_1 : initialCheck physical (table 14 1) 16 64=true := by decide +kernel
private theorem initDir14_1 : ∀ j,dirInitialCheck (table 14 1) (dir 14 1 j)=true := by decide +kernel
theorem checked14_1 : dualCheck physical (table 14 1) (dir 14 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 14 1 n=true ∧ ∀ j,cachedDir 14 1 j n=true := by
    fin_cases n
    · exact order14_1_0
    · exact order14_1_1
    · exact order14_1_2
    · exact order14_1_3
    · exact order14_1_4
    · exact order14_1_5
    · exact order14_1_6
    · exact order14_1_7
    · exact order14_1_8
    · exact order14_1_9
    · exact order14_1_10
    · exact order14_1_11
    · exact order14_1_12
    · exact order14_1_13
    · exact order14_1_14
    · exact order14_1_15
    · exact order14_1_16
    · exact order14_1_17
  apply assemble initial14_1
  · intro n; rw [←cachedBase_eq pSq14_1];exact (c n).1
  · intro j;refine ⟨initDir14_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq14_1 (dSq14_1 j)];exact (c n).2 j
#print axioms checked14_1
end HopfSpec.Round2iArc
