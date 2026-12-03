import Round2iRow30B0Grade0
import Round2iRow30B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial30_0 : initialCheck physical (table 30 0) 16 64=true := by decide +kernel
private theorem initDir30_0 : ∀ j,dirInitialCheck (table 30 0) (dir 30 0 j)=true := by decide +kernel
theorem checked30_0 : dualCheck physical (table 30 0) (dir 30 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 30 0 n=true ∧ ∀ j,cachedDir 30 0 j n=true := by
    fin_cases n
    · exact order30_0_0
    · exact order30_0_1
    · exact order30_0_2
    · exact order30_0_3
    · exact order30_0_4
    · exact order30_0_5
    · exact order30_0_6
    · exact order30_0_7
    · exact order30_0_8
    · exact order30_0_9
    · exact order30_0_10
    · exact order30_0_11
    · exact order30_0_12
    · exact order30_0_13
    · exact order30_0_14
    · exact order30_0_15
    · exact order30_0_16
  apply assemble initial30_0
  · intro n; rw [←cachedBase_eq pSq30_0];exact (c n).1
  · intro j;refine ⟨initDir30_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq30_0 (dSq30_0 j)];exact (c n).2 j
#print axioms checked30_0
end HopfSpec.Round2iArc
