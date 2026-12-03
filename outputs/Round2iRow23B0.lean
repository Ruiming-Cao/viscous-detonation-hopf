import Round2iRow23B0Grade0
import Round2iRow23B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial23_0 : initialCheck physical (table 23 0) 16 64=true := by decide +kernel
private theorem initDir23_0 : ∀ j,dirInitialCheck (table 23 0) (dir 23 0 j)=true := by decide +kernel
theorem checked23_0 : dualCheck physical (table 23 0) (dir 23 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 23 0 n=true ∧ ∀ j,cachedDir 23 0 j n=true := by
    fin_cases n
    · exact order23_0_0
    · exact order23_0_1
    · exact order23_0_2
    · exact order23_0_3
    · exact order23_0_4
    · exact order23_0_5
    · exact order23_0_6
    · exact order23_0_7
    · exact order23_0_8
    · exact order23_0_9
    · exact order23_0_10
    · exact order23_0_11
    · exact order23_0_12
    · exact order23_0_13
    · exact order23_0_14
    · exact order23_0_15
    · exact order23_0_16
  apply assemble initial23_0
  · intro n; rw [←cachedBase_eq pSq23_0];exact (c n).1
  · intro j;refine ⟨initDir23_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq23_0 (dSq23_0 j)];exact (c n).2 j
#print axioms checked23_0
end HopfSpec.Round2iArc
