import Round2iRow22B1Grade0
import Round2iRow22B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial22_1 : initialCheck physical (table 22 1) 16 64=true := by decide +kernel
private theorem initDir22_1 : ∀ j,dirInitialCheck (table 22 1) (dir 22 1 j)=true := by decide +kernel
theorem checked22_1 : dualCheck physical (table 22 1) (dir 22 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 22 1 n=true ∧ ∀ j,cachedDir 22 1 j n=true := by
    fin_cases n
    · exact order22_1_0
    · exact order22_1_1
    · exact order22_1_2
    · exact order22_1_3
    · exact order22_1_4
    · exact order22_1_5
    · exact order22_1_6
    · exact order22_1_7
    · exact order22_1_8
    · exact order22_1_9
    · exact order22_1_10
    · exact order22_1_11
    · exact order22_1_12
    · exact order22_1_13
    · exact order22_1_14
    · exact order22_1_15
    · exact order22_1_16
    · exact order22_1_17
  apply assemble initial22_1
  · intro n; rw [←cachedBase_eq pSq22_1];exact (c n).1
  · intro j;refine ⟨initDir22_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq22_1 (dSq22_1 j)];exact (c n).2 j
#print axioms checked22_1
end HopfSpec.Round2iArc
