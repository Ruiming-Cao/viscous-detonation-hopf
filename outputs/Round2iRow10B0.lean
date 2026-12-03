import Round2iRow10B0Grade0
import Round2iRow10B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial10_0 : initialCheck physical (table 10 0) 16 64=true := by decide +kernel
private theorem initDir10_0 : ∀ j,dirInitialCheck (table 10 0) (dir 10 0 j)=true := by decide +kernel
theorem checked10_0 : dualCheck physical (table 10 0) (dir 10 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 10 0 n=true ∧ ∀ j,cachedDir 10 0 j n=true := by
    fin_cases n
    · exact order10_0_0
    · exact order10_0_1
    · exact order10_0_2
    · exact order10_0_3
    · exact order10_0_4
    · exact order10_0_5
    · exact order10_0_6
    · exact order10_0_7
    · exact order10_0_8
    · exact order10_0_9
    · exact order10_0_10
    · exact order10_0_11
    · exact order10_0_12
    · exact order10_0_13
    · exact order10_0_14
    · exact order10_0_15
    · exact order10_0_16
  apply assemble initial10_0
  · intro n; rw [←cachedBase_eq pSq10_0];exact (c n).1
  · intro j;refine ⟨initDir10_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq10_0 (dSq10_0 j)];exact (c n).2 j
#print axioms checked10_0
end HopfSpec.Round2iArc
