import Round2mRow14S1B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c14_1_0_6 : cc 14 1 0 6=true := by decide +kernel
theorem v14_1_0_6 : vc 14 1 0 6=true ∧ ∀ j,tangent 14 1 0 j 6=true := by decide +kernel
theorem c14_1_0_7 : cc 14 1 0 7=true := by decide +kernel
theorem v14_1_0_7 : vc 14 1 0 7=true ∧ ∀ j,tangent 14 1 0 j 7=true := by decide +kernel
theorem c14_1_0_8 : cc 14 1 0 8=true := by decide +kernel
theorem v14_1_0_8 : vc 14 1 0 8=true ∧ ∀ j,tangent 14 1 0 j 8=true := by decide +kernel
theorem c14_1_0_9 : cc 14 1 0 9=true := by decide +kernel
theorem v14_1_0_9 : vc 14 1 0 9=true ∧ ∀ j,tangent 14 1 0 j 9=true := by decide +kernel
theorem c14_1_0_10 : cc 14 1 0 10=true := by decide +kernel
theorem v14_1_0_10 : vc 14 1 0 10=true ∧ ∀ j,tangent 14 1 0 j 10=true := by decide +kernel
theorem c14_1_0_11 : cc 14 1 0 11=true := by decide +kernel
theorem c14_1_0_12 : cc 14 1 0 12=true := by decide +kernel
theorem center14_1_0 : Round2hTaylor.check physical (cTable 14 1 0) (1/32) 16 64 13=true := by
  apply center_sound cs14_1_0 ci14_1_0
  intro n;fin_cases n
  · exact c14_1_0_0
  · exact c14_1_0_1
  · exact c14_1_0_2
  · exact c14_1_0_3
  · exact c14_1_0_4
  · exact c14_1_0_5
  · exact c14_1_0_6
  · exact c14_1_0_7
  · exact c14_1_0_8
  · exact c14_1_0_9
  · exact c14_1_0_10
  · exact c14_1_0_11
  · exact c14_1_0_12
theorem variation14_1_0 : dualCheck physical (table 14 1 0) (dir 14 1 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 14 1 0 n=true ∧ ∀ j,tangent 14 1 0 j n=true := by
    fin_cases n
    · exact v14_1_0_0
    · exact v14_1_0_1
    · exact v14_1_0_2
    · exact v14_1_0_3
    · exact v14_1_0_4
    · exact v14_1_0_5
    · exact v14_1_0_6
    · exact v14_1_0_7
    · exact v14_1_0_8
    · exact v14_1_0_9
    · exact v14_1_0_10
  exact variation_sound vs14_1_0 ds14_1_0 vi14_1_0 di14_1_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center14_1_0
#print axioms variation14_1_0
end HopfSpec.Round2mArc
