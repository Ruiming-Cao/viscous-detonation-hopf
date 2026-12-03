import TailArc649RowS9B0Start
namespace HopfSpec.TailArc649
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v9_0_6 : vc 9 0 6=true ∧ ∀ j,tangent 9 0 j 6=true := by decide +kernel
theorem variation9_0 : dualCheck physical (table 9 0) (dir 9 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 9 0 n=true ∧ ∀ j,tangent 9 0 j n=true := by
    fin_cases n
    · exact v9_0_0
    · exact v9_0_1
    · exact v9_0_2
    · exact v9_0_3
    · exact v9_0_4
    · exact v9_0_5
    · exact v9_0_6
  exact variation_sound vs9_0 ds9_0 vi9_0 di9_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation9_0
end HopfSpec.TailArc649
