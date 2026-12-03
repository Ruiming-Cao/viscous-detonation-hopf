import Round2iRow27B1Grade0
import Round2iRow27B1Grade1
namespace HopfSpec.Round2iArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
private theorem initial27_1 : initialCheck physical (table 27 1) 16 64=true := by decide +kernel
private theorem initDir27_1 : ∀ j,dirInitialCheck (table 27 1) (dir 27 1 j)=true := by decide +kernel
theorem checked27_1 : dualCheck physical (table 27 1) (dir 27 1) (1/128) 16 64 18 = true := by
  have c (n : Fin 18) : cachedBase 27 1 n=true ∧ ∀ j,cachedDir 27 1 j n=true := by
    fin_cases n
    · exact order27_1_0
    · exact order27_1_1
    · exact order27_1_2
    · exact order27_1_3
    · exact order27_1_4
    · exact order27_1_5
    · exact order27_1_6
    · exact order27_1_7
    · exact order27_1_8
    · exact order27_1_9
    · exact order27_1_10
    · exact order27_1_11
    · exact order27_1_12
    · exact order27_1_13
    · exact order27_1_14
    · exact order27_1_15
    · exact order27_1_16
    · exact order27_1_17
  apply assemble initial27_1
  · intro n; rw [←cachedBase_eq pSq27_1];exact (c n).1
  · intro j;refine ⟨initDir27_1 j,fun n=>?_⟩
    rw [←cachedDir_eq pSq27_1 (dSq27_1 j)];exact (c n).2 j
#print axioms checked27_1
end HopfSpec.Round2iArc
