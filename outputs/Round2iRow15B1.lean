import Round2iRow15B1Grade0
import Round2iRow15B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial15_1 : initialCheck physical (table 15 1) 16 64=true := by decide +kernel
private theorem initDir15_1 : ∀ j,dirInitialCheck (table 15 1) (dir 15 1 j)=true := by decide +kernel
theorem checked15_1 : dualCheck physical (table 15 1) (dir 15 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 15 1 n=true ∧ ∀ j,cachedDir 15 1 j n=true := by
    fin_cases n
    · exact order15_1_0
    · exact order15_1_1
    · exact order15_1_2
    · exact order15_1_3
    · exact order15_1_4
    · exact order15_1_5
    · exact order15_1_6
    · exact order15_1_7
    · exact order15_1_8
    · exact order15_1_9
    · exact order15_1_10
    · exact order15_1_11
    · exact order15_1_12
    · exact order15_1_13
    · exact order15_1_14
    · exact order15_1_15
    · exact order15_1_16
    · exact order15_1_17
  apply assemble initial15_1
  · intro n; rw [←cachedBase_eq pSq15_1];exact (c n).1
  · intro j;refine ⟨initDir15_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq15_1 (dSq15_1 j)];exact (c n).2 j
#print axioms checked15_1
end HopfSpec.Round2iArc
