import Round2iRow31B0Grade0
import Round2iRow31B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial31_0 : initialCheck physical (table 31 0) 16 64=true := by decide +kernel
private theorem initDir31_0 : ∀ j,dirInitialCheck (table 31 0) (dir 31 0 j)=true := by decide +kernel
theorem checked31_0 : dualCheck physical (table 31 0) (dir 31 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 31 0 n=true ∧ ∀ j,cachedDir 31 0 j n=true := by
    fin_cases n
    · exact order31_0_0
    · exact order31_0_1
    · exact order31_0_2
    · exact order31_0_3
    · exact order31_0_4
    · exact order31_0_5
    · exact order31_0_6
    · exact order31_0_7
    · exact order31_0_8
    · exact order31_0_9
    · exact order31_0_10
    · exact order31_0_11
    · exact order31_0_12
    · exact order31_0_13
    · exact order31_0_14
    · exact order31_0_15
    · exact order31_0_16
  apply assemble initial31_0
  · intro n; rw [←cachedBase_eq pSq31_0];exact (c n).1
  · intro j;refine ⟨initDir31_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq31_0 (dSq31_0 j)];exact (c n).2 j
#print axioms checked31_0
end HopfSpec.Round2iArc
