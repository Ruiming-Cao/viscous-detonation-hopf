import Round2mRow12S4B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c12_4_0_6 : cc 12 4 0 6=true := by decide +kernel
theorem v12_4_0_6 : vc 12 4 0 6=true ∧ ∀ j,tangent 12 4 0 j 6=true := by decide +kernel
theorem c12_4_0_7 : cc 12 4 0 7=true := by decide +kernel
theorem v12_4_0_7 : vc 12 4 0 7=true ∧ ∀ j,tangent 12 4 0 j 7=true := by decide +kernel
theorem c12_4_0_8 : cc 12 4 0 8=true := by decide +kernel
theorem v12_4_0_8 : vc 12 4 0 8=true ∧ ∀ j,tangent 12 4 0 j 8=true := by decide +kernel
theorem c12_4_0_9 : cc 12 4 0 9=true := by decide +kernel
theorem v12_4_0_9 : vc 12 4 0 9=true ∧ ∀ j,tangent 12 4 0 j 9=true := by decide +kernel
theorem c12_4_0_10 : cc 12 4 0 10=true := by decide +kernel
theorem v12_4_0_10 : vc 12 4 0 10=true ∧ ∀ j,tangent 12 4 0 j 10=true := by decide +kernel
theorem c12_4_0_11 : cc 12 4 0 11=true := by decide +kernel
theorem c12_4_0_12 : cc 12 4 0 12=true := by decide +kernel
theorem center12_4_0 : Round2hTaylor.check physical (cTable 12 4 0) (1/32) 16 64 13=true := by
  apply center_sound cs12_4_0 ci12_4_0
  intro n;fin_cases n
  · exact c12_4_0_0
  · exact c12_4_0_1
  · exact c12_4_0_2
  · exact c12_4_0_3
  · exact c12_4_0_4
  · exact c12_4_0_5
  · exact c12_4_0_6
  · exact c12_4_0_7
  · exact c12_4_0_8
  · exact c12_4_0_9
  · exact c12_4_0_10
  · exact c12_4_0_11
  · exact c12_4_0_12
theorem variation12_4_0 : dualCheck physical (table 12 4 0) (dir 12 4 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 12 4 0 n=true ∧ ∀ j,tangent 12 4 0 j n=true := by
    fin_cases n
    · exact v12_4_0_0
    · exact v12_4_0_1
    · exact v12_4_0_2
    · exact v12_4_0_3
    · exact v12_4_0_4
    · exact v12_4_0_5
    · exact v12_4_0_6
    · exact v12_4_0_7
    · exact v12_4_0_8
    · exact v12_4_0_9
    · exact v12_4_0_10
  exact variation_sound vs12_4_0 ds12_4_0 vi12_4_0 di12_4_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center12_4_0
#print axioms variation12_4_0
end HopfSpec.Round2mArc
