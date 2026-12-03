import TailArc628RowS10B0Start
namespace HopfSpec.TailArc628
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v10_0_6 : vc 10 0 6=true ∧ ∀ j,tangent 10 0 j 6=true := by decide +kernel
theorem variation10_0 : dualCheck physical (table 10 0) (dir 10 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 10 0 n=true ∧ ∀ j,tangent 10 0 j n=true := by
    fin_cases n
    · exact v10_0_0
    · exact v10_0_1
    · exact v10_0_2
    · exact v10_0_3
    · exact v10_0_4
    · exact v10_0_5
    · exact v10_0_6
  exact variation_sound vs10_0 ds10_0 vi10_0 di10_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation10_0
end HopfSpec.TailArc628
