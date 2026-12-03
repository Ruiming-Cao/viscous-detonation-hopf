import Round2iRow23B1Grade0
import Round2iRow23B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial23_1 : initialCheck physical (table 23 1) 16 64=true := by decide +kernel
private theorem initDir23_1 : ∀ j,dirInitialCheck (table 23 1) (dir 23 1 j)=true := by decide +kernel
theorem checked23_1 : dualCheck physical (table 23 1) (dir 23 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 23 1 n=true ∧ ∀ j,cachedDir 23 1 j n=true := by
    fin_cases n
    · exact order23_1_0
    · exact order23_1_1
    · exact order23_1_2
    · exact order23_1_3
    · exact order23_1_4
    · exact order23_1_5
    · exact order23_1_6
    · exact order23_1_7
    · exact order23_1_8
    · exact order23_1_9
    · exact order23_1_10
    · exact order23_1_11
    · exact order23_1_12
    · exact order23_1_13
    · exact order23_1_14
    · exact order23_1_15
    · exact order23_1_16
    · exact order23_1_17
  apply assemble initial23_1
  · intro n; rw [←cachedBase_eq pSq23_1];exact (c n).1
  · intro j;refine ⟨initDir23_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq23_1 (dSq23_1 j)];exact (c n).2 j
#print axioms checked23_1
end HopfSpec.Round2iArc
