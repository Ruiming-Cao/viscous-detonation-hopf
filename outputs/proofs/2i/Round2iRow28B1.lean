import Round2iRow28B1Grade0
import Round2iRow28B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial28_1 : initialCheck physical (table 28 1) 16 64=true := by decide +kernel
private theorem initDir28_1 : ∀ j,dirInitialCheck (table 28 1) (dir 28 1 j)=true := by decide +kernel
theorem checked28_1 : dualCheck physical (table 28 1) (dir 28 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 28 1 n=true ∧ ∀ j,cachedDir 28 1 j n=true := by
    fin_cases n
    · exact order28_1_0
    · exact order28_1_1
    · exact order28_1_2
    · exact order28_1_3
    · exact order28_1_4
    · exact order28_1_5
    · exact order28_1_6
    · exact order28_1_7
    · exact order28_1_8
    · exact order28_1_9
    · exact order28_1_10
    · exact order28_1_11
    · exact order28_1_12
    · exact order28_1_13
    · exact order28_1_14
    · exact order28_1_15
    · exact order28_1_16
    · exact order28_1_17
  apply assemble initial28_1
  · intro n; rw [←cachedBase_eq pSq28_1];exact (c n).1
  · intro j;refine ⟨initDir28_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq28_1 (dSq28_1 j)];exact (c n).2 j
#print axioms checked28_1
end HopfSpec.Round2iArc
