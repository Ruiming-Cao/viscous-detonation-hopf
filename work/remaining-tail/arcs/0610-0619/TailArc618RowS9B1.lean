import TailArc618RowS9B1Start
namespace HopfSpec.TailArc618
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v9_1_6 : vc 9 1 6=true ∧ ∀ j,tangent 9 1 j 6=true := by decide +kernel
theorem v9_1_7 : vc 9 1 7=true ∧ ∀ j,tangent 9 1 j 7=true := by decide +kernel
theorem variation9_1 : dualCheck physical (table 9 1) (dir 9 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 9 1 n=true ∧ ∀ j,tangent 9 1 j n=true := by
    fin_cases n
    · exact v9_1_0
    · exact v9_1_1
    · exact v9_1_2
    · exact v9_1_3
    · exact v9_1_4
    · exact v9_1_5
    · exact v9_1_6
    · exact v9_1_7
  exact variation_sound vs9_1 ds9_1 vi9_1 di9_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation9_1
end HopfSpec.TailArc618
