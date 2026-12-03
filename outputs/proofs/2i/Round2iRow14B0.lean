import Round2iRow14B0Grade0
import Round2iRow14B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial14_0 : initialCheck physical (table 14 0) 16 64=true := by decide +kernel
private theorem initDir14_0 : ∀ j,dirInitialCheck (table 14 0) (dir 14 0 j)=true := by decide +kernel
theorem checked14_0 : dualCheck physical (table 14 0) (dir 14 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 14 0 n=true ∧ ∀ j,cachedDir 14 0 j n=true := by
    fin_cases n
    · exact order14_0_0
    · exact order14_0_1
    · exact order14_0_2
    · exact order14_0_3
    · exact order14_0_4
    · exact order14_0_5
    · exact order14_0_6
    · exact order14_0_7
    · exact order14_0_8
    · exact order14_0_9
    · exact order14_0_10
    · exact order14_0_11
    · exact order14_0_12
    · exact order14_0_13
    · exact order14_0_14
    · exact order14_0_15
    · exact order14_0_16
  apply assemble initial14_0
  · intro n; rw [←cachedBase_eq pSq14_0];exact (c n).1
  · intro j;refine ⟨initDir14_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq14_0 (dSq14_0 j)];exact (c n).2 j
#print axioms checked14_0
end HopfSpec.Round2iArc
