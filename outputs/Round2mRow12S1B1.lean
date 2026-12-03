import Round2mRow12S1B1Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c12_1_1_6 : cc 12 1 1 6=true := by decide +kernel
theorem v12_1_1_6 : vc 12 1 1 6=true ∧ ∀ j,tangent 12 1 1 j 6=true := by decide +kernel
theorem c12_1_1_7 : cc 12 1 1 7=true := by decide +kernel
theorem v12_1_1_7 : vc 12 1 1 7=true ∧ ∀ j,tangent 12 1 1 j 7=true := by decide +kernel
theorem c12_1_1_8 : cc 12 1 1 8=true := by decide +kernel
theorem v12_1_1_8 : vc 12 1 1 8=true ∧ ∀ j,tangent 12 1 1 j 8=true := by decide +kernel
theorem c12_1_1_9 : cc 12 1 1 9=true := by decide +kernel
theorem v12_1_1_9 : vc 12 1 1 9=true ∧ ∀ j,tangent 12 1 1 j 9=true := by decide +kernel
theorem c12_1_1_10 : cc 12 1 1 10=true := by decide +kernel
theorem v12_1_1_10 : vc 12 1 1 10=true ∧ ∀ j,tangent 12 1 1 j 10=true := by decide +kernel
theorem c12_1_1_11 : cc 12 1 1 11=true := by decide +kernel
theorem v12_1_1_11 : vc 12 1 1 11=true ∧ ∀ j,tangent 12 1 1 j 11=true := by decide +kernel
theorem c12_1_1_12 : cc 12 1 1 12=true := by decide +kernel
theorem c12_1_1_13 : cc 12 1 1 13=true := by decide +kernel
theorem center12_1_1 : Round2hTaylor.check physical (cTable 12 1 1) (1/32) 16 64 14=true := by
  apply center_sound cs12_1_1 ci12_1_1
  intro n;fin_cases n
  · exact c12_1_1_0
  · exact c12_1_1_1
  · exact c12_1_1_2
  · exact c12_1_1_3
  · exact c12_1_1_4
  · exact c12_1_1_5
  · exact c12_1_1_6
  · exact c12_1_1_7
  · exact c12_1_1_8
  · exact c12_1_1_9
  · exact c12_1_1_10
  · exact c12_1_1_11
  · exact c12_1_1_12
  · exact c12_1_1_13
theorem variation12_1_1 : dualCheck physical (table 12 1 1) (dir 12 1 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 12 1 1 n=true ∧ ∀ j,tangent 12 1 1 j n=true := by
    fin_cases n
    · exact v12_1_1_0
    · exact v12_1_1_1
    · exact v12_1_1_2
    · exact v12_1_1_3
    · exact v12_1_1_4
    · exact v12_1_1_5
    · exact v12_1_1_6
    · exact v12_1_1_7
    · exact v12_1_1_8
    · exact v12_1_1_9
    · exact v12_1_1_10
    · exact v12_1_1_11
  exact variation_sound vs12_1_1 ds12_1_1 vi12_1_1 di12_1_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center12_1_1
#print axioms variation12_1_1
end HopfSpec.Round2mArc
