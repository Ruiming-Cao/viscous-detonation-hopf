import TailArc649RowS14B0Start
namespace HopfSpec.TailArc649
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v14_0_6 : vc 14 0 6=true ∧ ∀ j,tangent 14 0 j 6=true := by decide +kernel
theorem variation14_0 : dualCheck physical (table 14 0) (dir 14 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 14 0 n=true ∧ ∀ j,tangent 14 0 j n=true := by
    fin_cases n
    · exact v14_0_0
    · exact v14_0_1
    · exact v14_0_2
    · exact v14_0_3
    · exact v14_0_4
    · exact v14_0_5
    · exact v14_0_6
  exact variation_sound vs14_0 ds14_0 vi14_0 di14_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation14_0
end HopfSpec.TailArc649
