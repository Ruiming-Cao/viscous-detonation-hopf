import Round2iRow07B0Grade0
import Round2iRow07B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial7_0 : initialCheck physical (table 7 0) 16 64=true := by decide +kernel
private theorem initDir7_0 : ∀ j,dirInitialCheck (table 7 0) (dir 7 0 j)=true := by decide +kernel
theorem checked7_0 : dualCheck physical (table 7 0) (dir 7 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 7 0 n=true ∧ ∀ j,cachedDir 7 0 j n=true := by
    fin_cases n
    · exact order7_0_0
    · exact order7_0_1
    · exact order7_0_2
    · exact order7_0_3
    · exact order7_0_4
    · exact order7_0_5
    · exact order7_0_6
    · exact order7_0_7
    · exact order7_0_8
    · exact order7_0_9
    · exact order7_0_10
    · exact order7_0_11
    · exact order7_0_12
    · exact order7_0_13
    · exact order7_0_14
    · exact order7_0_15
    · exact order7_0_16
  apply assemble initial7_0
  · intro n; rw [←cachedBase_eq pSq7_0];exact (c n).1
  · intro j;refine ⟨initDir7_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq7_0 (dSq7_0 j)];exact (c n).2 j
#print axioms checked7_0
end HopfSpec.Round2iArc
