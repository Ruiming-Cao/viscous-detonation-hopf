import Round2mRow11S4B1Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c11_4_1_6 : cc 11 4 1 6=true := by decide +kernel
theorem v11_4_1_6 : vc 11 4 1 6=true ∧ ∀ j,tangent 11 4 1 j 6=true := by decide +kernel
theorem c11_4_1_7 : cc 11 4 1 7=true := by decide +kernel
theorem v11_4_1_7 : vc 11 4 1 7=true ∧ ∀ j,tangent 11 4 1 j 7=true := by decide +kernel
theorem c11_4_1_8 : cc 11 4 1 8=true := by decide +kernel
theorem v11_4_1_8 : vc 11 4 1 8=true ∧ ∀ j,tangent 11 4 1 j 8=true := by decide +kernel
theorem c11_4_1_9 : cc 11 4 1 9=true := by decide +kernel
theorem v11_4_1_9 : vc 11 4 1 9=true ∧ ∀ j,tangent 11 4 1 j 9=true := by decide +kernel
theorem c11_4_1_10 : cc 11 4 1 10=true := by decide +kernel
theorem v11_4_1_10 : vc 11 4 1 10=true ∧ ∀ j,tangent 11 4 1 j 10=true := by decide +kernel
theorem c11_4_1_11 : cc 11 4 1 11=true := by decide +kernel
theorem v11_4_1_11 : vc 11 4 1 11=true ∧ ∀ j,tangent 11 4 1 j 11=true := by decide +kernel
theorem c11_4_1_12 : cc 11 4 1 12=true := by decide +kernel
theorem c11_4_1_13 : cc 11 4 1 13=true := by decide +kernel
theorem c11_4_1_14 : cc 11 4 1 14=true := by decide +kernel
theorem c11_4_1_15 : cc 11 4 1 15=true := by decide +kernel
theorem center11_4_1 : Round2hTaylor.check physical (cTable 11 4 1) (1/32) 16 64 16=true := by
  apply center_sound cs11_4_1 ci11_4_1
  intro n;fin_cases n
  · exact c11_4_1_0
  · exact c11_4_1_1
  · exact c11_4_1_2
  · exact c11_4_1_3
  · exact c11_4_1_4
  · exact c11_4_1_5
  · exact c11_4_1_6
  · exact c11_4_1_7
  · exact c11_4_1_8
  · exact c11_4_1_9
  · exact c11_4_1_10
  · exact c11_4_1_11
  · exact c11_4_1_12
  · exact c11_4_1_13
  · exact c11_4_1_14
  · exact c11_4_1_15
theorem variation11_4_1 : dualCheck physical (table 11 4 1) (dir 11 4 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 11 4 1 n=true ∧ ∀ j,tangent 11 4 1 j n=true := by
    fin_cases n
    · exact v11_4_1_0
    · exact v11_4_1_1
    · exact v11_4_1_2
    · exact v11_4_1_3
    · exact v11_4_1_4
    · exact v11_4_1_5
    · exact v11_4_1_6
    · exact v11_4_1_7
    · exact v11_4_1_8
    · exact v11_4_1_9
    · exact v11_4_1_10
    · exact v11_4_1_11
  exact variation_sound vs11_4_1 ds11_4_1 vi11_4_1 di11_4_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center11_4_1
#print axioms variation11_4_1
end HopfSpec.Round2mArc
