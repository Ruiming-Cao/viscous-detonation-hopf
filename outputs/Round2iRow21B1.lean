import Round2iRow21B1Grade0
import Round2iRow21B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial21_1 : initialCheck physical (table 21 1) 16 64=true := by decide +kernel
private theorem initDir21_1 : ∀ j,dirInitialCheck (table 21 1) (dir 21 1 j)=true := by decide +kernel
theorem checked21_1 : dualCheck physical (table 21 1) (dir 21 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 21 1 n=true ∧ ∀ j,cachedDir 21 1 j n=true := by
    fin_cases n
    · exact order21_1_0
    · exact order21_1_1
    · exact order21_1_2
    · exact order21_1_3
    · exact order21_1_4
    · exact order21_1_5
    · exact order21_1_6
    · exact order21_1_7
    · exact order21_1_8
    · exact order21_1_9
    · exact order21_1_10
    · exact order21_1_11
    · exact order21_1_12
    · exact order21_1_13
    · exact order21_1_14
    · exact order21_1_15
    · exact order21_1_16
    · exact order21_1_17
  apply assemble initial21_1
  · intro n; rw [←cachedBase_eq pSq21_1];exact (c n).1
  · intro j;refine ⟨initDir21_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq21_1 (dSq21_1 j)];exact (c n).2 j
#print axioms checked21_1
end HopfSpec.Round2iArc
