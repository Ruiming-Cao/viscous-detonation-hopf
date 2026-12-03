import Round2iRow30B1Grade0
import Round2iRow30B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial30_1 : initialCheck physical (table 30 1) 16 64=true := by decide +kernel
private theorem initDir30_1 : ∀ j,dirInitialCheck (table 30 1) (dir 30 1 j)=true := by decide +kernel
theorem checked30_1 : dualCheck physical (table 30 1) (dir 30 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 30 1 n=true ∧ ∀ j,cachedDir 30 1 j n=true := by
    fin_cases n
    · exact order30_1_0
    · exact order30_1_1
    · exact order30_1_2
    · exact order30_1_3
    · exact order30_1_4
    · exact order30_1_5
    · exact order30_1_6
    · exact order30_1_7
    · exact order30_1_8
    · exact order30_1_9
    · exact order30_1_10
    · exact order30_1_11
    · exact order30_1_12
    · exact order30_1_13
    · exact order30_1_14
    · exact order30_1_15
    · exact order30_1_16
    · exact order30_1_17
  apply assemble initial30_1
  · intro n; rw [←cachedBase_eq pSq30_1];exact (c n).1
  · intro j;refine ⟨initDir30_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq30_1 (dSq30_1 j)];exact (c n).2 j
#print axioms checked30_1
end HopfSpec.Round2iArc
