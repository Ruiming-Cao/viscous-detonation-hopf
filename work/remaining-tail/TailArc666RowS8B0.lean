import TailArc666RowS8B0Start
namespace HopfSpec.TailArc666
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v8_0_6 : vc 8 0 6=true ∧ ∀ j,tangent 8 0 j 6=true := by decide +kernel
theorem variation8_0 : dualCheck physical (table 8 0) (dir 8 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 8 0 n=true ∧ ∀ j,tangent 8 0 j n=true := by
    fin_cases n
    · exact v8_0_0
    · exact v8_0_1
    · exact v8_0_2
    · exact v8_0_3
    · exact v8_0_4
    · exact v8_0_5
    · exact v8_0_6
  exact variation_sound vs8_0 ds8_0 vi8_0 di8_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation8_0
end HopfSpec.TailArc666
