import Round2iRow12B1Grade0
import Round2iRow12B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial12_1 : initialCheck physical (table 12 1) 16 64=true := by decide +kernel
private theorem initDir12_1 : ∀ j,dirInitialCheck (table 12 1) (dir 12 1 j)=true := by decide +kernel
theorem checked12_1 : dualCheck physical (table 12 1) (dir 12 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 12 1 n=true ∧ ∀ j,cachedDir 12 1 j n=true := by
    fin_cases n
    · exact order12_1_0
    · exact order12_1_1
    · exact order12_1_2
    · exact order12_1_3
    · exact order12_1_4
    · exact order12_1_5
    · exact order12_1_6
    · exact order12_1_7
    · exact order12_1_8
    · exact order12_1_9
    · exact order12_1_10
    · exact order12_1_11
    · exact order12_1_12
    · exact order12_1_13
    · exact order12_1_14
    · exact order12_1_15
    · exact order12_1_16
    · exact order12_1_17
  apply assemble initial12_1
  · intro n; rw [←cachedBase_eq pSq12_1];exact (c n).1
  · intro j;refine ⟨initDir12_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq12_1 (dSq12_1 j)];exact (c n).2 j
#print axioms checked12_1
end HopfSpec.Round2iArc
