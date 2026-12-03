import Round2iRow11B1Grade0
import Round2iRow11B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial11_1 : initialCheck physical (table 11 1) 16 64=true := by decide +kernel
private theorem initDir11_1 : ∀ j,dirInitialCheck (table 11 1) (dir 11 1 j)=true := by decide +kernel
theorem checked11_1 : dualCheck physical (table 11 1) (dir 11 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 11 1 n=true ∧ ∀ j,cachedDir 11 1 j n=true := by
    fin_cases n
    · exact order11_1_0
    · exact order11_1_1
    · exact order11_1_2
    · exact order11_1_3
    · exact order11_1_4
    · exact order11_1_5
    · exact order11_1_6
    · exact order11_1_7
    · exact order11_1_8
    · exact order11_1_9
    · exact order11_1_10
    · exact order11_1_11
    · exact order11_1_12
    · exact order11_1_13
    · exact order11_1_14
    · exact order11_1_15
    · exact order11_1_16
    · exact order11_1_17
  apply assemble initial11_1
  · intro n; rw [←cachedBase_eq pSq11_1];exact (c n).1
  · intro j;refine ⟨initDir11_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq11_1 (dSq11_1 j)];exact (c n).2 j
#print axioms checked11_1
end HopfSpec.Round2iArc
