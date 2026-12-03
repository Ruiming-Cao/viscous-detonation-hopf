import Round2iRow29B1Grade0
import Round2iRow29B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial29_1 : initialCheck physical (table 29 1) 16 64=true := by decide +kernel
private theorem initDir29_1 : ∀ j,dirInitialCheck (table 29 1) (dir 29 1 j)=true := by decide +kernel
theorem checked29_1 : dualCheck physical (table 29 1) (dir 29 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 29 1 n=true ∧ ∀ j,cachedDir 29 1 j n=true := by
    fin_cases n
    · exact order29_1_0
    · exact order29_1_1
    · exact order29_1_2
    · exact order29_1_3
    · exact order29_1_4
    · exact order29_1_5
    · exact order29_1_6
    · exact order29_1_7
    · exact order29_1_8
    · exact order29_1_9
    · exact order29_1_10
    · exact order29_1_11
    · exact order29_1_12
    · exact order29_1_13
    · exact order29_1_14
    · exact order29_1_15
    · exact order29_1_16
    · exact order29_1_17
  apply assemble initial29_1
  · intro n; rw [←cachedBase_eq pSq29_1];exact (c n).1
  · intro j;refine ⟨initDir29_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq29_1 (dSq29_1 j)];exact (c n).2 j
#print axioms checked29_1
end HopfSpec.Round2iArc
