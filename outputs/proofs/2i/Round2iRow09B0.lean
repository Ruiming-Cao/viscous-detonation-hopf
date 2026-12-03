import Round2iRow09B0Grade0
import Round2iRow09B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial9_0 : initialCheck physical (table 9 0) 16 64=true := by decide +kernel
private theorem initDir9_0 : ∀ j,dirInitialCheck (table 9 0) (dir 9 0 j)=true := by decide +kernel
theorem checked9_0 : dualCheck physical (table 9 0) (dir 9 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 9 0 n=true ∧ ∀ j,cachedDir 9 0 j n=true := by
    fin_cases n
    · exact order9_0_0
    · exact order9_0_1
    · exact order9_0_2
    · exact order9_0_3
    · exact order9_0_4
    · exact order9_0_5
    · exact order9_0_6
    · exact order9_0_7
    · exact order9_0_8
    · exact order9_0_9
    · exact order9_0_10
    · exact order9_0_11
    · exact order9_0_12
    · exact order9_0_13
    · exact order9_0_14
    · exact order9_0_15
    · exact order9_0_16
  apply assemble initial9_0
  · intro n; rw [←cachedBase_eq pSq9_0];exact (c n).1
  · intro j;refine ⟨initDir9_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq9_0 (dSq9_0 j)];exact (c n).2 j
#print axioms checked9_0
end HopfSpec.Round2iArc
