import TailArc659RowS13B1Start
namespace HopfSpec.TailArc659
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v13_1_6 : vc 13 1 6=true ∧ ∀ j,tangent 13 1 j 6=true := by decide +kernel
theorem v13_1_7 : vc 13 1 7=true ∧ ∀ j,tangent 13 1 j 7=true := by decide +kernel
theorem variation13_1 : dualCheck physical (table 13 1) (dir 13 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 13 1 n=true ∧ ∀ j,tangent 13 1 j n=true := by
    fin_cases n
    · exact v13_1_0
    · exact v13_1_1
    · exact v13_1_2
    · exact v13_1_3
    · exact v13_1_4
    · exact v13_1_5
    · exact v13_1_6
    · exact v13_1_7
  exact variation_sound vs13_1 ds13_1 vi13_1 di13_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation13_1
end HopfSpec.TailArc659
