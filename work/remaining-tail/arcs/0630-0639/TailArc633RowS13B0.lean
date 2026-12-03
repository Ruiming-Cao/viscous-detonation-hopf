import TailArc633RowS13B0Start
namespace HopfSpec.TailArc633
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v13_0_6 : vc 13 0 6=true ∧ ∀ j,tangent 13 0 j 6=true := by decide +kernel
theorem variation13_0 : dualCheck physical (table 13 0) (dir 13 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 13 0 n=true ∧ ∀ j,tangent 13 0 j n=true := by
    fin_cases n
    · exact v13_0_0
    · exact v13_0_1
    · exact v13_0_2
    · exact v13_0_3
    · exact v13_0_4
    · exact v13_0_5
    · exact v13_0_6
  exact variation_sound vs13_0 ds13_0 vi13_0 di13_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation13_0
end HopfSpec.TailArc633
