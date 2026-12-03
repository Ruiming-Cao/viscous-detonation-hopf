import Round2iRow18B0Grade0
import Round2iRow18B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial18_0 : initialCheck physical (table 18 0) 16 64=true := by decide +kernel
private theorem initDir18_0 : ∀ j,dirInitialCheck (table 18 0) (dir 18 0 j)=true := by decide +kernel
theorem checked18_0 : dualCheck physical (table 18 0) (dir 18 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 18 0 n=true ∧ ∀ j,cachedDir 18 0 j n=true := by
    fin_cases n
    · exact order18_0_0
    · exact order18_0_1
    · exact order18_0_2
    · exact order18_0_3
    · exact order18_0_4
    · exact order18_0_5
    · exact order18_0_6
    · exact order18_0_7
    · exact order18_0_8
    · exact order18_0_9
    · exact order18_0_10
    · exact order18_0_11
    · exact order18_0_12
    · exact order18_0_13
    · exact order18_0_14
    · exact order18_0_15
    · exact order18_0_16
  apply assemble initial18_0
  · intro n; rw [←cachedBase_eq pSq18_0];exact (c n).1
  · intro j;refine ⟨initDir18_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq18_0 (dSq18_0 j)];exact (c n).2 j
#print axioms checked18_0
end HopfSpec.Round2iArc
