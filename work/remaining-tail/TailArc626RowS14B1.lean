import TailArc626RowS14B1Start
namespace HopfSpec.TailArc626
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v14_1_6 : vc 14 1 6=true ∧ ∀ j,tangent 14 1 j 6=true := by decide +kernel
theorem v14_1_7 : vc 14 1 7=true ∧ ∀ j,tangent 14 1 j 7=true := by decide +kernel
theorem variation14_1 : dualCheck physical (table 14 1) (dir 14 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 14 1 n=true ∧ ∀ j,tangent 14 1 j n=true := by
    fin_cases n
    · exact v14_1_0
    · exact v14_1_1
    · exact v14_1_2
    · exact v14_1_3
    · exact v14_1_4
    · exact v14_1_5
    · exact v14_1_6
    · exact v14_1_7
  exact variation_sound vs14_1 ds14_1 vi14_1 di14_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation14_1
end HopfSpec.TailArc626
