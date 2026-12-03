import Round2iRow15B0Grade0
import Round2iRow15B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial15_0 : initialCheck physical (table 15 0) 16 64=true := by decide +kernel
private theorem initDir15_0 : ∀ j,dirInitialCheck (table 15 0) (dir 15 0 j)=true := by decide +kernel
theorem checked15_0 : dualCheck physical (table 15 0) (dir 15 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 15 0 n=true ∧ ∀ j,cachedDir 15 0 j n=true := by
    fin_cases n
    · exact order15_0_0
    · exact order15_0_1
    · exact order15_0_2
    · exact order15_0_3
    · exact order15_0_4
    · exact order15_0_5
    · exact order15_0_6
    · exact order15_0_7
    · exact order15_0_8
    · exact order15_0_9
    · exact order15_0_10
    · exact order15_0_11
    · exact order15_0_12
    · exact order15_0_13
    · exact order15_0_14
    · exact order15_0_15
    · exact order15_0_16
  apply assemble initial15_0
  · intro n; rw [←cachedBase_eq pSq15_0];exact (c n).1
  · intro j;refine ⟨initDir15_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq15_0 (dSq15_0 j)];exact (c n).2 j
#print axioms checked15_0
end HopfSpec.Round2iArc
