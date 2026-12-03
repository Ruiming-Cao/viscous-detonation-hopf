import TailArc664RowS15B0Start
namespace HopfSpec.TailArc664
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v15_0_6 : vc 15 0 6=true ∧ ∀ j,tangent 15 0 j 6=true := by decide +kernel
theorem variation15_0 : dualCheck physical (table 15 0) (dir 15 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 15 0 n=true ∧ ∀ j,tangent 15 0 j n=true := by
    fin_cases n
    · exact v15_0_0
    · exact v15_0_1
    · exact v15_0_2
    · exact v15_0_3
    · exact v15_0_4
    · exact v15_0_5
    · exact v15_0_6
  exact variation_sound vs15_0 ds15_0 vi15_0 di15_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation15_0
end HopfSpec.TailArc664
