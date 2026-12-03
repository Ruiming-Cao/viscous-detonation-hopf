import Round2iRow26B1Grade0
import Round2iRow26B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial26_1 : initialCheck physical (table 26 1) 16 64=true := by decide +kernel
private theorem initDir26_1 : ∀ j,dirInitialCheck (table 26 1) (dir 26 1 j)=true := by decide +kernel
theorem checked26_1 : dualCheck physical (table 26 1) (dir 26 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 26 1 n=true ∧ ∀ j,cachedDir 26 1 j n=true := by
    fin_cases n
    · exact order26_1_0
    · exact order26_1_1
    · exact order26_1_2
    · exact order26_1_3
    · exact order26_1_4
    · exact order26_1_5
    · exact order26_1_6
    · exact order26_1_7
    · exact order26_1_8
    · exact order26_1_9
    · exact order26_1_10
    · exact order26_1_11
    · exact order26_1_12
    · exact order26_1_13
    · exact order26_1_14
    · exact order26_1_15
    · exact order26_1_16
    · exact order26_1_17
  apply assemble initial26_1
  · intro n; rw [←cachedBase_eq pSq26_1];exact (c n).1
  · intro j;refine ⟨initDir26_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq26_1 (dSq26_1 j)];exact (c n).2 j
#print axioms checked26_1
end HopfSpec.Round2iArc
