import Round2iRow09B1Grade0
import Round2iRow09B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial9_1 : initialCheck physical (table 9 1) 16 64=true := by decide +kernel
private theorem initDir9_1 : ∀ j,dirInitialCheck (table 9 1) (dir 9 1 j)=true := by decide +kernel
theorem checked9_1 : dualCheck physical (table 9 1) (dir 9 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 9 1 n=true ∧ ∀ j,cachedDir 9 1 j n=true := by
    fin_cases n
    · exact order9_1_0
    · exact order9_1_1
    · exact order9_1_2
    · exact order9_1_3
    · exact order9_1_4
    · exact order9_1_5
    · exact order9_1_6
    · exact order9_1_7
    · exact order9_1_8
    · exact order9_1_9
    · exact order9_1_10
    · exact order9_1_11
    · exact order9_1_12
    · exact order9_1_13
    · exact order9_1_14
    · exact order9_1_15
    · exact order9_1_16
    · exact order9_1_17
  apply assemble initial9_1
  · intro n; rw [←cachedBase_eq pSq9_1];exact (c n).1
  · intro j;refine ⟨initDir9_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq9_1 (dSq9_1 j)];exact (c n).2 j
#print axioms checked9_1
end HopfSpec.Round2iArc
