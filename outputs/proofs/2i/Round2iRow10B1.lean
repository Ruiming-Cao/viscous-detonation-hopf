import Round2iRow10B1Grade0
import Round2iRow10B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial10_1 : initialCheck physical (table 10 1) 16 64=true := by decide +kernel
private theorem initDir10_1 : ∀ j,dirInitialCheck (table 10 1) (dir 10 1 j)=true := by decide +kernel
theorem checked10_1 : dualCheck physical (table 10 1) (dir 10 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 10 1 n=true ∧ ∀ j,cachedDir 10 1 j n=true := by
    fin_cases n
    · exact order10_1_0
    · exact order10_1_1
    · exact order10_1_2
    · exact order10_1_3
    · exact order10_1_4
    · exact order10_1_5
    · exact order10_1_6
    · exact order10_1_7
    · exact order10_1_8
    · exact order10_1_9
    · exact order10_1_10
    · exact order10_1_11
    · exact order10_1_12
    · exact order10_1_13
    · exact order10_1_14
    · exact order10_1_15
    · exact order10_1_16
    · exact order10_1_17
  apply assemble initial10_1
  · intro n; rw [←cachedBase_eq pSq10_1];exact (c n).1
  · intro j;refine ⟨initDir10_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq10_1 (dSq10_1 j)];exact (c n).2 j
#print axioms checked10_1
end HopfSpec.Round2iArc
