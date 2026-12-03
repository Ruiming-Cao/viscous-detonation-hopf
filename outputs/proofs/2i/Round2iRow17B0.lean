import Round2iRow17B0Grade0
import Round2iRow17B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial17_0 : initialCheck physical (table 17 0) 16 64=true := by decide +kernel
private theorem initDir17_0 : ∀ j,dirInitialCheck (table 17 0) (dir 17 0 j)=true := by decide +kernel
theorem checked17_0 : dualCheck physical (table 17 0) (dir 17 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 17 0 n=true ∧ ∀ j,cachedDir 17 0 j n=true := by
    fin_cases n
    · exact order17_0_0
    · exact order17_0_1
    · exact order17_0_2
    · exact order17_0_3
    · exact order17_0_4
    · exact order17_0_5
    · exact order17_0_6
    · exact order17_0_7
    · exact order17_0_8
    · exact order17_0_9
    · exact order17_0_10
    · exact order17_0_11
    · exact order17_0_12
    · exact order17_0_13
    · exact order17_0_14
    · exact order17_0_15
    · exact order17_0_16
  apply assemble initial17_0
  · intro n; rw [←cachedBase_eq pSq17_0];exact (c n).1
  · intro j;refine ⟨initDir17_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq17_0 (dSq17_0 j)];exact (c n).2 j
#print axioms checked17_0
end HopfSpec.Round2iArc
