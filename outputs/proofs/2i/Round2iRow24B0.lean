import Round2iRow24B0Grade0
import Round2iRow24B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial24_0 : initialCheck physical (table 24 0) 16 64=true := by decide +kernel
private theorem initDir24_0 : ∀ j,dirInitialCheck (table 24 0) (dir 24 0 j)=true := by decide +kernel
theorem checked24_0 : dualCheck physical (table 24 0) (dir 24 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 24 0 n=true ∧ ∀ j,cachedDir 24 0 j n=true := by
    fin_cases n
    · exact order24_0_0
    · exact order24_0_1
    · exact order24_0_2
    · exact order24_0_3
    · exact order24_0_4
    · exact order24_0_5
    · exact order24_0_6
    · exact order24_0_7
    · exact order24_0_8
    · exact order24_0_9
    · exact order24_0_10
    · exact order24_0_11
    · exact order24_0_12
    · exact order24_0_13
    · exact order24_0_14
    · exact order24_0_15
    · exact order24_0_16
  apply assemble initial24_0
  · intro n; rw [←cachedBase_eq pSq24_0];exact (c n).1
  · intro j;refine ⟨initDir24_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq24_0 (dSq24_0 j)];exact (c n).2 j
#print axioms checked24_0
end HopfSpec.Round2iArc
