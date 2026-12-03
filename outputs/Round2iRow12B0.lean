import Round2iRow12B0Grade0
import Round2iRow12B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial12_0 : initialCheck physical (table 12 0) 16 64=true := by decide +kernel
private theorem initDir12_0 : ∀ j,dirInitialCheck (table 12 0) (dir 12 0 j)=true := by decide +kernel
theorem checked12_0 : dualCheck physical (table 12 0) (dir 12 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 12 0 n=true ∧ ∀ j,cachedDir 12 0 j n=true := by
    fin_cases n
    · exact order12_0_0
    · exact order12_0_1
    · exact order12_0_2
    · exact order12_0_3
    · exact order12_0_4
    · exact order12_0_5
    · exact order12_0_6
    · exact order12_0_7
    · exact order12_0_8
    · exact order12_0_9
    · exact order12_0_10
    · exact order12_0_11
    · exact order12_0_12
    · exact order12_0_13
    · exact order12_0_14
    · exact order12_0_15
    · exact order12_0_16
  apply assemble initial12_0
  · intro n; rw [←cachedBase_eq pSq12_0];exact (c n).1
  · intro j;refine ⟨initDir12_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq12_0 (dSq12_0 j)];exact (c n).2 j
#print axioms checked12_0
end HopfSpec.Round2iArc
