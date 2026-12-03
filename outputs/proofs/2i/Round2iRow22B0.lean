import Round2iRow22B0Grade0
import Round2iRow22B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial22_0 : initialCheck physical (table 22 0) 16 64=true := by decide +kernel
private theorem initDir22_0 : ∀ j,dirInitialCheck (table 22 0) (dir 22 0 j)=true := by decide +kernel
theorem checked22_0 : dualCheck physical (table 22 0) (dir 22 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 22 0 n=true ∧ ∀ j,cachedDir 22 0 j n=true := by
    fin_cases n
    · exact order22_0_0
    · exact order22_0_1
    · exact order22_0_2
    · exact order22_0_3
    · exact order22_0_4
    · exact order22_0_5
    · exact order22_0_6
    · exact order22_0_7
    · exact order22_0_8
    · exact order22_0_9
    · exact order22_0_10
    · exact order22_0_11
    · exact order22_0_12
    · exact order22_0_13
    · exact order22_0_14
    · exact order22_0_15
    · exact order22_0_16
  apply assemble initial22_0
  · intro n; rw [←cachedBase_eq pSq22_0];exact (c n).1
  · intro j;refine ⟨initDir22_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq22_0 (dSq22_0 j)];exact (c n).2 j
#print axioms checked22_0
end HopfSpec.Round2iArc
