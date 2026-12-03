import TailArc655RowS10B1Start
namespace HopfSpec.TailArc655
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v10_1_6 : vc 10 1 6=true ∧ ∀ j,tangent 10 1 j 6=true := by decide +kernel
theorem v10_1_7 : vc 10 1 7=true ∧ ∀ j,tangent 10 1 j 7=true := by decide +kernel
theorem variation10_1 : dualCheck physical (table 10 1) (dir 10 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 10 1 n=true ∧ ∀ j,tangent 10 1 j n=true := by
    fin_cases n
    · exact v10_1_0
    · exact v10_1_1
    · exact v10_1_2
    · exact v10_1_3
    · exact v10_1_4
    · exact v10_1_5
    · exact v10_1_6
    · exact v10_1_7
  exact variation_sound vs10_1 ds10_1 vi10_1 di10_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation10_1
end HopfSpec.TailArc655
