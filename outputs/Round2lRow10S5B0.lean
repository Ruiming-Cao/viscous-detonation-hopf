import Round2lRow10S5B0Start
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c10_5_0_6 : cc 10 5 0 6=true := by decide +kernel
theorem v10_5_0_6 : vc 10 5 0 6=true ∧ ∀ j,tangent 10 5 0 j 6=true := by decide +kernel
theorem c10_5_0_7 : cc 10 5 0 7=true := by decide +kernel
theorem v10_5_0_7 : vc 10 5 0 7=true ∧ ∀ j,tangent 10 5 0 j 7=true := by decide +kernel
theorem c10_5_0_8 : cc 10 5 0 8=true := by decide +kernel
theorem v10_5_0_8 : vc 10 5 0 8=true ∧ ∀ j,tangent 10 5 0 j 8=true := by decide +kernel
theorem c10_5_0_9 : cc 10 5 0 9=true := by decide +kernel
theorem v10_5_0_9 : vc 10 5 0 9=true ∧ ∀ j,tangent 10 5 0 j 9=true := by decide +kernel
theorem c10_5_0_10 : cc 10 5 0 10=true := by decide +kernel
theorem v10_5_0_10 : vc 10 5 0 10=true ∧ ∀ j,tangent 10 5 0 j 10=true := by decide +kernel
theorem c10_5_0_11 : cc 10 5 0 11=true := by decide +kernel
theorem c10_5_0_12 : cc 10 5 0 12=true := by decide +kernel
theorem center10_5_0 : Round2hTaylor.check physical (cTable 10 5 0) (1/32) 16 64 13=true := by
  apply center_sound cs10_5_0 ci10_5_0
  intro n;fin_cases n
  · exact c10_5_0_0
  · exact c10_5_0_1
  · exact c10_5_0_2
  · exact c10_5_0_3
  · exact c10_5_0_4
  · exact c10_5_0_5
  · exact c10_5_0_6
  · exact c10_5_0_7
  · exact c10_5_0_8
  · exact c10_5_0_9
  · exact c10_5_0_10
  · exact c10_5_0_11
  · exact c10_5_0_12
theorem variation10_5_0 : dualCheck physical (table 10 5 0) (dir 10 5 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 10 5 0 n=true ∧ ∀ j,tangent 10 5 0 j n=true := by
    fin_cases n
    · exact v10_5_0_0
    · exact v10_5_0_1
    · exact v10_5_0_2
    · exact v10_5_0_3
    · exact v10_5_0_4
    · exact v10_5_0_5
    · exact v10_5_0_6
    · exact v10_5_0_7
    · exact v10_5_0_8
    · exact v10_5_0_9
    · exact v10_5_0_10
  exact variation_sound vs10_5_0 ds10_5_0 vi10_5_0 di10_5_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center10_5_0
#print axioms variation10_5_0
end HopfSpec.Round2lArc
