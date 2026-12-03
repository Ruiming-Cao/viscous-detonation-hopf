import TailArc633RowS15B1Start
namespace HopfSpec.TailArc633
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v15_1_6 : vc 15 1 6=true ∧ ∀ j,tangent 15 1 j 6=true := by decide +kernel
theorem v15_1_7 : vc 15 1 7=true ∧ ∀ j,tangent 15 1 j 7=true := by decide +kernel
theorem variation15_1 : dualCheck physical (table 15 1) (dir 15 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 15 1 n=true ∧ ∀ j,tangent 15 1 j n=true := by
    fin_cases n
    · exact v15_1_0
    · exact v15_1_1
    · exact v15_1_2
    · exact v15_1_3
    · exact v15_1_4
    · exact v15_1_5
    · exact v15_1_6
    · exact v15_1_7
  exact variation_sound vs15_1 ds15_1 vi15_1 di15_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation15_1
end HopfSpec.TailArc633
