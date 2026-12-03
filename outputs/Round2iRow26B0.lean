import Round2iRow26B0Grade0
import Round2iRow26B0Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial26_0 : initialCheck physical (table 26 0) 16 64=true := by decide +kernel
private theorem initDir26_0 : ∀ j,dirInitialCheck (table 26 0) (dir 26 0 j)=true := by decide +kernel
theorem checked26_0 : dualCheck physical (table 26 0) (dir 26 0) (1/128) 16 64 17 = true := by
  have c (n : Fin 17) : cachedBase 26 0 n=true ∧ ∀ j,cachedDir 26 0 j n=true := by
    fin_cases n
    · exact order26_0_0
    · exact order26_0_1
    · exact order26_0_2
    · exact order26_0_3
    · exact order26_0_4
    · exact order26_0_5
    · exact order26_0_6
    · exact order26_0_7
    · exact order26_0_8
    · exact order26_0_9
    · exact order26_0_10
    · exact order26_0_11
    · exact order26_0_12
    · exact order26_0_13
    · exact order26_0_14
    · exact order26_0_15
    · exact order26_0_16
  apply assemble initial26_0
  · intro n; rw [←cachedBase_eq pSq26_0];exact (c n).1
  · intro j;refine ⟨initDir26_0 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq26_0 (dSq26_0 j)];exact (c n).2 j
#print axioms checked26_0
end HopfSpec.Round2iArc
