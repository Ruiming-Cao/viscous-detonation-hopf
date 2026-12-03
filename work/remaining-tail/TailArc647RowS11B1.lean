import TailArc647RowS11B1Start
namespace HopfSpec.TailArc647
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v11_1_6 : vc 11 1 6=true ∧ ∀ j,tangent 11 1 j 6=true := by decide +kernel
theorem v11_1_7 : vc 11 1 7=true ∧ ∀ j,tangent 11 1 j 7=true := by decide +kernel
theorem variation11_1 : dualCheck physical (table 11 1) (dir 11 1) (1/64) 16 64 8 = true := by
  have h (n : Fin 8) : vc 11 1 n=true ∧ ∀ j,tangent 11 1 j n=true := by
    fin_cases n
    · exact v11_1_0
    · exact v11_1_1
    · exact v11_1_2
    · exact v11_1_3
    · exact v11_1_4
    · exact v11_1_5
    · exact v11_1_6
    · exact v11_1_7
  exact variation_sound vs11_1 ds11_1 vi11_1 di11_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation11_1
end HopfSpec.TailArc647
