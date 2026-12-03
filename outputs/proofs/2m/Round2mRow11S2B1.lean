import Round2mRow11S2B1Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c11_2_1_6 : cc 11 2 1 6=true := by decide +kernel
theorem v11_2_1_6 : vc 11 2 1 6=true ∧ ∀ j,tangent 11 2 1 j 6=true := by decide +kernel
theorem c11_2_1_7 : cc 11 2 1 7=true := by decide +kernel
theorem v11_2_1_7 : vc 11 2 1 7=true ∧ ∀ j,tangent 11 2 1 j 7=true := by decide +kernel
theorem c11_2_1_8 : cc 11 2 1 8=true := by decide +kernel
theorem v11_2_1_8 : vc 11 2 1 8=true ∧ ∀ j,tangent 11 2 1 j 8=true := by decide +kernel
theorem c11_2_1_9 : cc 11 2 1 9=true := by decide +kernel
theorem v11_2_1_9 : vc 11 2 1 9=true ∧ ∀ j,tangent 11 2 1 j 9=true := by decide +kernel
theorem c11_2_1_10 : cc 11 2 1 10=true := by decide +kernel
theorem v11_2_1_10 : vc 11 2 1 10=true ∧ ∀ j,tangent 11 2 1 j 10=true := by decide +kernel
theorem c11_2_1_11 : cc 11 2 1 11=true := by decide +kernel
theorem v11_2_1_11 : vc 11 2 1 11=true ∧ ∀ j,tangent 11 2 1 j 11=true := by decide +kernel
theorem c11_2_1_12 : cc 11 2 1 12=true := by decide +kernel
theorem c11_2_1_13 : cc 11 2 1 13=true := by decide +kernel
theorem c11_2_1_14 : cc 11 2 1 14=true := by decide +kernel
theorem c11_2_1_15 : cc 11 2 1 15=true := by decide +kernel
theorem center11_2_1 : Round2hTaylor.check physical (cTable 11 2 1) (1/32) 16 64 16=true := by
  apply center_sound cs11_2_1 ci11_2_1
  intro n;fin_cases n
  · exact c11_2_1_0
  · exact c11_2_1_1
  · exact c11_2_1_2
  · exact c11_2_1_3
  · exact c11_2_1_4
  · exact c11_2_1_5
  · exact c11_2_1_6
  · exact c11_2_1_7
  · exact c11_2_1_8
  · exact c11_2_1_9
  · exact c11_2_1_10
  · exact c11_2_1_11
  · exact c11_2_1_12
  · exact c11_2_1_13
  · exact c11_2_1_14
  · exact c11_2_1_15
theorem variation11_2_1 : dualCheck physical (table 11 2 1) (dir 11 2 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 11 2 1 n=true ∧ ∀ j,tangent 11 2 1 j n=true := by
    fin_cases n
    · exact v11_2_1_0
    · exact v11_2_1_1
    · exact v11_2_1_2
    · exact v11_2_1_3
    · exact v11_2_1_4
    · exact v11_2_1_5
    · exact v11_2_1_6
    · exact v11_2_1_7
    · exact v11_2_1_8
    · exact v11_2_1_9
    · exact v11_2_1_10
    · exact v11_2_1_11
  exact variation_sound vs11_2_1 ds11_2_1 vi11_2_1 di11_2_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center11_2_1
#print axioms variation11_2_1
end HopfSpec.Round2mArc
