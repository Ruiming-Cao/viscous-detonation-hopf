import Round2mRow15S2B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c15_2_0_6 : cc 15 2 0 6=true := by decide +kernel
theorem v15_2_0_6 : vc 15 2 0 6=true ∧ ∀ j,tangent 15 2 0 j 6=true := by decide +kernel
theorem c15_2_0_7 : cc 15 2 0 7=true := by decide +kernel
theorem v15_2_0_7 : vc 15 2 0 7=true ∧ ∀ j,tangent 15 2 0 j 7=true := by decide +kernel
theorem c15_2_0_8 : cc 15 2 0 8=true := by decide +kernel
theorem v15_2_0_8 : vc 15 2 0 8=true ∧ ∀ j,tangent 15 2 0 j 8=true := by decide +kernel
theorem c15_2_0_9 : cc 15 2 0 9=true := by decide +kernel
theorem v15_2_0_9 : vc 15 2 0 9=true ∧ ∀ j,tangent 15 2 0 j 9=true := by decide +kernel
theorem c15_2_0_10 : cc 15 2 0 10=true := by decide +kernel
theorem v15_2_0_10 : vc 15 2 0 10=true ∧ ∀ j,tangent 15 2 0 j 10=true := by decide +kernel
theorem c15_2_0_11 : cc 15 2 0 11=true := by decide +kernel
theorem c15_2_0_12 : cc 15 2 0 12=true := by decide +kernel
theorem c15_2_0_13 : cc 15 2 0 13=true := by decide +kernel
theorem c15_2_0_14 : cc 15 2 0 14=true := by decide +kernel
theorem center15_2_0 : Round2hTaylor.check physical (cTable 15 2 0) (1/32) 16 64 15=true := by
  apply center_sound cs15_2_0 ci15_2_0
  intro n;fin_cases n
  · exact c15_2_0_0
  · exact c15_2_0_1
  · exact c15_2_0_2
  · exact c15_2_0_3
  · exact c15_2_0_4
  · exact c15_2_0_5
  · exact c15_2_0_6
  · exact c15_2_0_7
  · exact c15_2_0_8
  · exact c15_2_0_9
  · exact c15_2_0_10
  · exact c15_2_0_11
  · exact c15_2_0_12
  · exact c15_2_0_13
  · exact c15_2_0_14
theorem variation15_2_0 : dualCheck physical (table 15 2 0) (dir 15 2 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 15 2 0 n=true ∧ ∀ j,tangent 15 2 0 j n=true := by
    fin_cases n
    · exact v15_2_0_0
    · exact v15_2_0_1
    · exact v15_2_0_2
    · exact v15_2_0_3
    · exact v15_2_0_4
    · exact v15_2_0_5
    · exact v15_2_0_6
    · exact v15_2_0_7
    · exact v15_2_0_8
    · exact v15_2_0_9
    · exact v15_2_0_10
  exact variation_sound vs15_2_0 ds15_2_0 vi15_2_0 di15_2_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center15_2_0
#print axioms variation15_2_0
end HopfSpec.Round2mArc
