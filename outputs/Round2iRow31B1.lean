import Round2iRow31B1Grade0
import Round2iRow31B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial31_1 : initialCheck physical (table 31 1) 16 64=true := by decide +kernel
private theorem initDir31_1 : ∀ j,dirInitialCheck (table 31 1) (dir 31 1 j)=true := by decide +kernel
theorem checked31_1 : dualCheck physical (table 31 1) (dir 31 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 31 1 n=true ∧ ∀ j,cachedDir 31 1 j n=true := by
    fin_cases n
    · exact order31_1_0
    · exact order31_1_1
    · exact order31_1_2
    · exact order31_1_3
    · exact order31_1_4
    · exact order31_1_5
    · exact order31_1_6
    · exact order31_1_7
    · exact order31_1_8
    · exact order31_1_9
    · exact order31_1_10
    · exact order31_1_11
    · exact order31_1_12
    · exact order31_1_13
    · exact order31_1_14
    · exact order31_1_15
    · exact order31_1_16
    · exact order31_1_17
  apply assemble initial31_1
  · intro n; rw [←cachedBase_eq pSq31_1];exact (c n).1
  · intro j;refine ⟨initDir31_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq31_1 (dSq31_1 j)];exact (c n).2 j
#print axioms checked31_1
end HopfSpec.Round2iArc
