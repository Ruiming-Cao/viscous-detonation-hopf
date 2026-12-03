import Round2iRow04B1Grade0
import Round2iRow04B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial4_1 : initialCheck physical (table 4 1) 16 64=true := by decide +kernel
private theorem initDir4_1 : ∀ j,dirInitialCheck (table 4 1) (dir 4 1 j)=true := by decide +kernel
theorem checked4_1 : dualCheck physical (table 4 1) (dir 4 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 4 1 n=true ∧ ∀ j,cachedDir 4 1 j n=true := by
    fin_cases n
    · exact order4_1_0
    · exact order4_1_1
    · exact order4_1_2
    · exact order4_1_3
    · exact order4_1_4
    · exact order4_1_5
    · exact order4_1_6
    · exact order4_1_7
    · exact order4_1_8
    · exact order4_1_9
    · exact order4_1_10
    · exact order4_1_11
    · exact order4_1_12
    · exact order4_1_13
    · exact order4_1_14
    · exact order4_1_15
    · exact order4_1_16
    · exact order4_1_17
  apply assemble initial4_1
  · intro n; rw [←cachedBase_eq pSq4_1];exact (c n).1
  · intro j;refine ⟨initDir4_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq4_1 (dSq4_1 j)];exact (c n).2 j
#print axioms checked4_1
end HopfSpec.Round2iArc
