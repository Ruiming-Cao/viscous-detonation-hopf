import Round2iRow21B0Grade0
import Round2iRow21B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial21_0 : initialCheck physical (table 21 0) 16 64=true := by decide +kernel
private theorem initDir21_0 : ∀ j,dirInitialCheck (table 21 0) (dir 21 0 j)=true := by decide +kernel
theorem checked21_0 : dualCheck physical (table 21 0) (dir 21 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 21 0 n=true ∧ ∀ j,cachedDir 21 0 j n=true := by
    fin_cases n
    · exact order21_0_0
    · exact order21_0_1
    · exact order21_0_2
    · exact order21_0_3
    · exact order21_0_4
    · exact order21_0_5
    · exact order21_0_6
    · exact order21_0_7
    · exact order21_0_8
    · exact order21_0_9
    · exact order21_0_10
    · exact order21_0_11
    · exact order21_0_12
    · exact order21_0_13
    · exact order21_0_14
    · exact order21_0_15
    · exact order21_0_16
  apply assemble initial21_0
  · intro n; rw [←cachedBase_eq pSq21_0];exact (c n).1
  · intro j;refine ⟨initDir21_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq21_0 (dSq21_0 j)];exact (c n).2 j
#print axioms checked21_0
end HopfSpec.Round2iArc
