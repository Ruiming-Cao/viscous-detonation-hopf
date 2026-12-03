import Round2iRow04B0Grade0
import Round2iRow04B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial4_0 : initialCheck physical (table 4 0) 16 64=true := by decide +kernel
private theorem initDir4_0 : ∀ j,dirInitialCheck (table 4 0) (dir 4 0 j)=true := by decide +kernel
theorem checked4_0 : dualCheck physical (table 4 0) (dir 4 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 4 0 n=true ∧ ∀ j,cachedDir 4 0 j n=true := by
    fin_cases n
    · exact order4_0_0
    · exact order4_0_1
    · exact order4_0_2
    · exact order4_0_3
    · exact order4_0_4
    · exact order4_0_5
    · exact order4_0_6
    · exact order4_0_7
    · exact order4_0_8
    · exact order4_0_9
    · exact order4_0_10
    · exact order4_0_11
    · exact order4_0_12
    · exact order4_0_13
    · exact order4_0_14
    · exact order4_0_15
    · exact order4_0_16
  apply assemble initial4_0
  · intro n; rw [←cachedBase_eq pSq4_0];exact (c n).1
  · intro j;refine ⟨initDir4_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq4_0 (dSq4_0 j)];exact (c n).2 j
#print axioms checked4_0
end HopfSpec.Round2iArc
