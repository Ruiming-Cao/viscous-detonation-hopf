import Round2iRow00B0Grade0
import Round2iRow00B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial0_0 : initialCheck physical (table 0 0) 16 64=true := by decide +kernel
private theorem initDir0_0 : ∀ j,dirInitialCheck (table 0 0) (dir 0 0 j)=true := by decide +kernel
theorem checked0_0 : dualCheck physical (table 0 0) (dir 0 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 0 0 n=true ∧ ∀ j,cachedDir 0 0 j n=true := by
    fin_cases n
    · exact order0_0_0
    · exact order0_0_1
    · exact order0_0_2
    · exact order0_0_3
    · exact order0_0_4
    · exact order0_0_5
    · exact order0_0_6
    · exact order0_0_7
    · exact order0_0_8
    · exact order0_0_9
    · exact order0_0_10
    · exact order0_0_11
    · exact order0_0_12
    · exact order0_0_13
    · exact order0_0_14
    · exact order0_0_15
    · exact order0_0_16
  apply assemble initial0_0
  · intro n; rw [←cachedBase_eq pSq0_0];exact (c n).1
  · intro j;refine ⟨initDir0_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq0_0 (dSq0_0 j)];exact (c n).2 j
#print axioms checked0_0
end HopfSpec.Round2iArc
