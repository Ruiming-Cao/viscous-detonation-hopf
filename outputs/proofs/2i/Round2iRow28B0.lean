import Round2iRow28B0Grade0
import Round2iRow28B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial28_0 : initialCheck physical (table 28 0) 16 64=true := by decide +kernel
private theorem initDir28_0 : ∀ j,dirInitialCheck (table 28 0) (dir 28 0 j)=true := by decide +kernel
theorem checked28_0 : dualCheck physical (table 28 0) (dir 28 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 28 0 n=true ∧ ∀ j,cachedDir 28 0 j n=true := by
    fin_cases n
    · exact order28_0_0
    · exact order28_0_1
    · exact order28_0_2
    · exact order28_0_3
    · exact order28_0_4
    · exact order28_0_5
    · exact order28_0_6
    · exact order28_0_7
    · exact order28_0_8
    · exact order28_0_9
    · exact order28_0_10
    · exact order28_0_11
    · exact order28_0_12
    · exact order28_0_13
    · exact order28_0_14
    · exact order28_0_15
    · exact order28_0_16
  apply assemble initial28_0
  · intro n; rw [←cachedBase_eq pSq28_0];exact (c n).1
  · intro j;refine ⟨initDir28_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq28_0 (dSq28_0 j)];exact (c n).2 j
#print axioms checked28_0
end HopfSpec.Round2iArc
