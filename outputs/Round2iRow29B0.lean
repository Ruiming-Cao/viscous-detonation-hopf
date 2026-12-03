import Round2iRow29B0Grade0
import Round2iRow29B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial29_0 : initialCheck physical (table 29 0) 16 64=true := by decide +kernel
private theorem initDir29_0 : ∀ j,dirInitialCheck (table 29 0) (dir 29 0 j)=true := by decide +kernel
theorem checked29_0 : dualCheck physical (table 29 0) (dir 29 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 29 0 n=true ∧ ∀ j,cachedDir 29 0 j n=true := by
    fin_cases n
    · exact order29_0_0
    · exact order29_0_1
    · exact order29_0_2
    · exact order29_0_3
    · exact order29_0_4
    · exact order29_0_5
    · exact order29_0_6
    · exact order29_0_7
    · exact order29_0_8
    · exact order29_0_9
    · exact order29_0_10
    · exact order29_0_11
    · exact order29_0_12
    · exact order29_0_13
    · exact order29_0_14
    · exact order29_0_15
    · exact order29_0_16
  apply assemble initial29_0
  · intro n; rw [←cachedBase_eq pSq29_0];exact (c n).1
  · intro j;refine ⟨initDir29_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq29_0 (dSq29_0 j)];exact (c n).2 j
#print axioms checked29_0
end HopfSpec.Round2iArc
