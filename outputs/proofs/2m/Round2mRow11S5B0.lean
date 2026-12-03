import Round2mRow11S5B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c11_5_0_6 : cc 11 5 0 6=true := by decide +kernel
theorem v11_5_0_6 : vc 11 5 0 6=true ∧ ∀ j,tangent 11 5 0 j 6=true := by decide +kernel
theorem c11_5_0_7 : cc 11 5 0 7=true := by decide +kernel
theorem v11_5_0_7 : vc 11 5 0 7=true ∧ ∀ j,tangent 11 5 0 j 7=true := by decide +kernel
theorem c11_5_0_8 : cc 11 5 0 8=true := by decide +kernel
theorem v11_5_0_8 : vc 11 5 0 8=true ∧ ∀ j,tangent 11 5 0 j 8=true := by decide +kernel
theorem c11_5_0_9 : cc 11 5 0 9=true := by decide +kernel
theorem v11_5_0_9 : vc 11 5 0 9=true ∧ ∀ j,tangent 11 5 0 j 9=true := by decide +kernel
theorem c11_5_0_10 : cc 11 5 0 10=true := by decide +kernel
theorem v11_5_0_10 : vc 11 5 0 10=true ∧ ∀ j,tangent 11 5 0 j 10=true := by decide +kernel
theorem c11_5_0_11 : cc 11 5 0 11=true := by decide +kernel
theorem c11_5_0_12 : cc 11 5 0 12=true := by decide +kernel
theorem c11_5_0_13 : cc 11 5 0 13=true := by decide +kernel
theorem c11_5_0_14 : cc 11 5 0 14=true := by decide +kernel
theorem center11_5_0 : Round2hTaylor.check physical (cTable 11 5 0) (1/32) 16 64 15=true := by
  apply center_sound cs11_5_0 ci11_5_0
  intro n;fin_cases n
  · exact c11_5_0_0
  · exact c11_5_0_1
  · exact c11_5_0_2
  · exact c11_5_0_3
  · exact c11_5_0_4
  · exact c11_5_0_5
  · exact c11_5_0_6
  · exact c11_5_0_7
  · exact c11_5_0_8
  · exact c11_5_0_9
  · exact c11_5_0_10
  · exact c11_5_0_11
  · exact c11_5_0_12
  · exact c11_5_0_13
  · exact c11_5_0_14
theorem variation11_5_0 : dualCheck physical (table 11 5 0) (dir 11 5 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 11 5 0 n=true ∧ ∀ j,tangent 11 5 0 j n=true := by
    fin_cases n
    · exact v11_5_0_0
    · exact v11_5_0_1
    · exact v11_5_0_2
    · exact v11_5_0_3
    · exact v11_5_0_4
    · exact v11_5_0_5
    · exact v11_5_0_6
    · exact v11_5_0_7
    · exact v11_5_0_8
    · exact v11_5_0_9
    · exact v11_5_0_10
  exact variation_sound vs11_5_0 ds11_5_0 vi11_5_0 di11_5_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center11_5_0
#print axioms variation11_5_0
end HopfSpec.Round2mArc
