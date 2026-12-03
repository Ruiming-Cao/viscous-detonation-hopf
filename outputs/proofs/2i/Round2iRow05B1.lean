import Round2iRow05B1Grade0
import Round2iRow05B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial5_1 : initialCheck physical (table 5 1) 16 64=true := by decide +kernel
private theorem initDir5_1 : ∀ j,dirInitialCheck (table 5 1) (dir 5 1 j)=true := by decide +kernel
theorem checked5_1 : dualCheck physical (table 5 1) (dir 5 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 5 1 n=true ∧ ∀ j,cachedDir 5 1 j n=true := by
    fin_cases n
    · exact order5_1_0
    · exact order5_1_1
    · exact order5_1_2
    · exact order5_1_3
    · exact order5_1_4
    · exact order5_1_5
    · exact order5_1_6
    · exact order5_1_7
    · exact order5_1_8
    · exact order5_1_9
    · exact order5_1_10
    · exact order5_1_11
    · exact order5_1_12
    · exact order5_1_13
    · exact order5_1_14
    · exact order5_1_15
    · exact order5_1_16
    · exact order5_1_17
  apply assemble initial5_1
  · intro n; rw [←cachedBase_eq pSq5_1];exact (c n).1
  · intro j;refine ⟨initDir5_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq5_1 (dSq5_1 j)];exact (c n).2 j
#print axioms checked5_1
end HopfSpec.Round2iArc
