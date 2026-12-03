import TailArc642RowS12B0Start
namespace HopfSpec.TailArc642
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v12_0_6 : vc 12 0 6=true ∧ ∀ j,tangent 12 0 j 6=true := by decide +kernel
theorem variation12_0 : dualCheck physical (table 12 0) (dir 12 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 12 0 n=true ∧ ∀ j,tangent 12 0 j n=true := by
    fin_cases n
    · exact v12_0_0
    · exact v12_0_1
    · exact v12_0_2
    · exact v12_0_3
    · exact v12_0_4
    · exact v12_0_5
    · exact v12_0_6
  exact variation_sound vs12_0 ds12_0 vi12_0 di12_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation12_0
end HopfSpec.TailArc642
