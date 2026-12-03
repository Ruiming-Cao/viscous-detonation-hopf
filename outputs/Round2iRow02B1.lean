import Round2iRow02B1Grade0
import Round2iRow02B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial2_1 : initialCheck physical (table 2 1) 16 64=true := by decide +kernel
private theorem initDir2_1 : ∀ j,dirInitialCheck (table 2 1) (dir 2 1 j)=true := by decide +kernel
theorem checked2_1 : dualCheck physical (table 2 1) (dir 2 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 2 1 n=true ∧ ∀ j,cachedDir 2 1 j n=true := by
    fin_cases n
    · exact order2_1_0
    · exact order2_1_1
    · exact order2_1_2
    · exact order2_1_3
    · exact order2_1_4
    · exact order2_1_5
    · exact order2_1_6
    · exact order2_1_7
    · exact order2_1_8
    · exact order2_1_9
    · exact order2_1_10
    · exact order2_1_11
    · exact order2_1_12
    · exact order2_1_13
    · exact order2_1_14
    · exact order2_1_15
    · exact order2_1_16
    · exact order2_1_17
  apply assemble initial2_1
  · intro n; rw [←cachedBase_eq pSq2_1];exact (c n).1
  · intro j;refine ⟨initDir2_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq2_1 (dSq2_1 j)];exact (c n).2 j
#print axioms checked2_1
end HopfSpec.Round2iArc
