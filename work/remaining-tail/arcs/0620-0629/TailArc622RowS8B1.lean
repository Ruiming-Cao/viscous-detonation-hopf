import TailArc622RowS8B1Start
namespace HopfSpec.TailArc622
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v8_1_6 : vc 8 1 6=true ∧ ∀ j,tangent 8 1 j 6=true := by decide +kernel
theorem v8_1_7 : vc 8 1 7=true ∧ ∀ j,tangent 8 1 j 7=true := by decide +kernel
theorem variation8_1 : dualCheck physical (table 8 1) (dir 8 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 8 1 n=true ∧ ∀ j,tangent 8 1 j n=true := by
    fin_cases n
    · exact v8_1_0
    · exact v8_1_1
    · exact v8_1_2
    · exact v8_1_3
    · exact v8_1_4
    · exact v8_1_5
    · exact v8_1_6
    · exact v8_1_7
  exact variation_sound vs8_1 ds8_1 vi8_1 di8_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation8_1
end HopfSpec.TailArc622
