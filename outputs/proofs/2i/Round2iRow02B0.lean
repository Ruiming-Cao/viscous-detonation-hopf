import Round2iRow02B0Grade0
import Round2iRow02B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial2_0 : initialCheck physical (table 2 0) 16 64=true := by decide +kernel
private theorem initDir2_0 : ∀ j,dirInitialCheck (table 2 0) (dir 2 0 j)=true := by decide +kernel
theorem checked2_0 : dualCheck physical (table 2 0) (dir 2 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 2 0 n=true ∧ ∀ j,cachedDir 2 0 j n=true := by
    fin_cases n
    · exact order2_0_0
    · exact order2_0_1
    · exact order2_0_2
    · exact order2_0_3
    · exact order2_0_4
    · exact order2_0_5
    · exact order2_0_6
    · exact order2_0_7
    · exact order2_0_8
    · exact order2_0_9
    · exact order2_0_10
    · exact order2_0_11
    · exact order2_0_12
    · exact order2_0_13
    · exact order2_0_14
    · exact order2_0_15
    · exact order2_0_16
  apply assemble initial2_0
  · intro n; rw [←cachedBase_eq pSq2_0];exact (c n).1
  · intro j;refine ⟨initDir2_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq2_0 (dSq2_0 j)];exact (c n).2 j
#print axioms checked2_0
end HopfSpec.Round2iArc
