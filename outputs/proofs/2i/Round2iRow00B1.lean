import Round2iRow00B1Grade0
import Round2iRow00B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial0_1 : initialCheck physical (table 0 1) 16 64=true := by decide +kernel
private theorem initDir0_1 : ∀ j,dirInitialCheck (table 0 1) (dir 0 1 j)=true := by decide +kernel
theorem checked0_1 : dualCheck physical (table 0 1) (dir 0 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 0 1 n=true ∧ ∀ j,cachedDir 0 1 j n=true := by
    fin_cases n
    · exact order0_1_0
    · exact order0_1_1
    · exact order0_1_2
    · exact order0_1_3
    · exact order0_1_4
    · exact order0_1_5
    · exact order0_1_6
    · exact order0_1_7
    · exact order0_1_8
    · exact order0_1_9
    · exact order0_1_10
    · exact order0_1_11
    · exact order0_1_12
    · exact order0_1_13
    · exact order0_1_14
    · exact order0_1_15
    · exact order0_1_16
    · exact order0_1_17
  apply assemble initial0_1
  · intro n; rw [←cachedBase_eq pSq0_1];exact (c n).1
  · intro j;refine ⟨initDir0_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq0_1 (dSq0_1 j)];exact (c n).2 j
#print axioms checked0_1
end HopfSpec.Round2iArc
