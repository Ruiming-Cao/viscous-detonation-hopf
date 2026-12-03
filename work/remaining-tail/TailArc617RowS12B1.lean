import TailArc617RowS12B1Start
namespace HopfSpec.TailArc617
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v12_1_6 : vc 12 1 6=true ∧ ∀ j,tangent 12 1 j 6=true := by decide +kernel
theorem v12_1_7 : vc 12 1 7=true ∧ ∀ j,tangent 12 1 j 7=true := by decide +kernel
theorem variation12_1 : dualCheck physical (table 12 1) (dir 12 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 12 1 n=true ∧ ∀ j,tangent 12 1 j n=true := by
    fin_cases n
    · exact v12_1_0
    · exact v12_1_1
    · exact v12_1_2
    · exact v12_1_3
    · exact v12_1_4
    · exact v12_1_5
    · exact v12_1_6
    · exact v12_1_7
  exact variation_sound vs12_1 ds12_1 vi12_1 di12_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation12_1
end HopfSpec.TailArc617
