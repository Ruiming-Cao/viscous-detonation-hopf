import TailArc663RowS11B0Start
namespace HopfSpec.TailArc663
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem v11_0_6 : vc 11 0 6=true ∧ ∀ j,tangent 11 0 j 6=true := by decide +kernel
theorem variation11_0 : dualCheck physical (table 11 0) (dir 11 0) (1/64) 16 64 7 = true := by
  have h (n : Fin 7) : vc 11 0 n=true ∧ ∀ j,tangent 11 0 j n=true := by
    fin_cases n
    · exact v11_0_0
    · exact v11_0_1
    · exact v11_0_2
    · exact v11_0_3
    · exact v11_0_4
    · exact v11_0_5
    · exact v11_0_6
  exact variation_sound vs11_0 ds11_0 vi11_0 di11_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation11_0
end HopfSpec.TailArc663
