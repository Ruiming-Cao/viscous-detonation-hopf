import Round2iRow24B1Grade0
import Round2iRow24B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial24_1 : initialCheck physical (table 24 1) 16 64=true := by decide +kernel
private theorem initDir24_1 : ∀ j,dirInitialCheck (table 24 1) (dir 24 1 j)=true := by decide +kernel
theorem checked24_1 : dualCheck physical (table 24 1) (dir 24 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 24 1 n=true ∧ ∀ j,cachedDir 24 1 j n=true := by
    fin_cases n
    · exact order24_1_0
    · exact order24_1_1
    · exact order24_1_2
    · exact order24_1_3
    · exact order24_1_4
    · exact order24_1_5
    · exact order24_1_6
    · exact order24_1_7
    · exact order24_1_8
    · exact order24_1_9
    · exact order24_1_10
    · exact order24_1_11
    · exact order24_1_12
    · exact order24_1_13
    · exact order24_1_14
    · exact order24_1_15
    · exact order24_1_16
    · exact order24_1_17
  apply assemble initial24_1
  · intro n; rw [←cachedBase_eq pSq24_1];exact (c n).1
  · intro j;refine ⟨initDir24_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq24_1 (dSq24_1 j)];exact (c n).2 j
#print axioms checked24_1
end HopfSpec.Round2iArc
