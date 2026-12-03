import Round2iRow20B1Grade0
import Round2iRow20B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial20_1 : initialCheck physical (table 20 1) 16 64=true := by decide +kernel
private theorem initDir20_1 : ∀ j,dirInitialCheck (table 20 1) (dir 20 1 j)=true := by decide +kernel
theorem checked20_1 : dualCheck physical (table 20 1) (dir 20 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 20 1 n=true ∧ ∀ j,cachedDir 20 1 j n=true := by
    fin_cases n
    · exact order20_1_0
    · exact order20_1_1
    · exact order20_1_2
    · exact order20_1_3
    · exact order20_1_4
    · exact order20_1_5
    · exact order20_1_6
    · exact order20_1_7
    · exact order20_1_8
    · exact order20_1_9
    · exact order20_1_10
    · exact order20_1_11
    · exact order20_1_12
    · exact order20_1_13
    · exact order20_1_14
    · exact order20_1_15
    · exact order20_1_16
    · exact order20_1_17
  apply assemble initial20_1
  · intro n; rw [←cachedBase_eq pSq20_1];exact (c n).1
  · intro j;refine ⟨initDir20_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq20_1 (dSq20_1 j)];exact (c n).2 j
#print axioms checked20_1
end HopfSpec.Round2iArc
