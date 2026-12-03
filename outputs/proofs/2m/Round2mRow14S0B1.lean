import Round2mRow14S0B1Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c14_0_1_6 : cc 14 0 1 6=true := by decide +kernel
theorem v14_0_1_6 : vc 14 0 1 6=true ∧ ∀ j,tangent 14 0 1 j 6=true := by decide +kernel
theorem c14_0_1_7 : cc 14 0 1 7=true := by decide +kernel
theorem v14_0_1_7 : vc 14 0 1 7=true ∧ ∀ j,tangent 14 0 1 j 7=true := by decide +kernel
theorem c14_0_1_8 : cc 14 0 1 8=true := by decide +kernel
theorem v14_0_1_8 : vc 14 0 1 8=true ∧ ∀ j,tangent 14 0 1 j 8=true := by decide +kernel
theorem c14_0_1_9 : cc 14 0 1 9=true := by decide +kernel
theorem v14_0_1_9 : vc 14 0 1 9=true ∧ ∀ j,tangent 14 0 1 j 9=true := by decide +kernel
theorem c14_0_1_10 : cc 14 0 1 10=true := by decide +kernel
theorem v14_0_1_10 : vc 14 0 1 10=true ∧ ∀ j,tangent 14 0 1 j 10=true := by decide +kernel
theorem c14_0_1_11 : cc 14 0 1 11=true := by decide +kernel
theorem v14_0_1_11 : vc 14 0 1 11=true ∧ ∀ j,tangent 14 0 1 j 11=true := by decide +kernel
theorem c14_0_1_12 : cc 14 0 1 12=true := by decide +kernel
theorem c14_0_1_13 : cc 14 0 1 13=true := by decide +kernel
theorem center14_0_1 : Round2hTaylor.check physical (cTable 14 0 1) (1/32) 16 64 14=true := by
  apply center_sound cs14_0_1 ci14_0_1
  intro n;fin_cases n
  · exact c14_0_1_0
  · exact c14_0_1_1
  · exact c14_0_1_2
  · exact c14_0_1_3
  · exact c14_0_1_4
  · exact c14_0_1_5
  · exact c14_0_1_6
  · exact c14_0_1_7
  · exact c14_0_1_8
  · exact c14_0_1_9
  · exact c14_0_1_10
  · exact c14_0_1_11
  · exact c14_0_1_12
  · exact c14_0_1_13
theorem variation14_0_1 : dualCheck physical (table 14 0 1) (dir 14 0 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 14 0 1 n=true ∧ ∀ j,tangent 14 0 1 j n=true := by
    fin_cases n
    · exact v14_0_1_0
    · exact v14_0_1_1
    · exact v14_0_1_2
    · exact v14_0_1_3
    · exact v14_0_1_4
    · exact v14_0_1_5
    · exact v14_0_1_6
    · exact v14_0_1_7
    · exact v14_0_1_8
    · exact v14_0_1_9
    · exact v14_0_1_10
    · exact v14_0_1_11
  exact variation_sound vs14_0_1 ds14_0_1 vi14_0_1 di14_0_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center14_0_1
#print axioms variation14_0_1
end HopfSpec.Round2mArc
