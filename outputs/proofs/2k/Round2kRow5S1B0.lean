import Round2kRow5S1B0Start
namespace HopfSpec.Round2kArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c5_1_0_6 : cc 5 1 0 6=true := by decide +kernel
theorem v5_1_0_6 : vc 5 1 0 6=true ∧ ∀ j,tangent 5 1 0 j 6=true := by decide +kernel
theorem c5_1_0_7 : cc 5 1 0 7=true := by decide +kernel
theorem v5_1_0_7 : vc 5 1 0 7=true ∧ ∀ j,tangent 5 1 0 j 7=true := by decide +kernel
theorem c5_1_0_8 : cc 5 1 0 8=true := by decide +kernel
theorem v5_1_0_8 : vc 5 1 0 8=true ∧ ∀ j,tangent 5 1 0 j 8=true := by decide +kernel
theorem c5_1_0_9 : cc 5 1 0 9=true := by decide +kernel
theorem v5_1_0_9 : vc 5 1 0 9=true ∧ ∀ j,tangent 5 1 0 j 9=true := by decide +kernel
theorem c5_1_0_10 : cc 5 1 0 10=true := by decide +kernel
theorem v5_1_0_10 : vc 5 1 0 10=true ∧ ∀ j,tangent 5 1 0 j 10=true := by decide +kernel
theorem c5_1_0_11 : cc 5 1 0 11=true := by decide +kernel
theorem c5_1_0_12 : cc 5 1 0 12=true := by decide +kernel
theorem center5_1_0 : Round2hTaylor.check physical (cTable 5 1 0) (1/32) 16 64 13=true := by
  apply center_sound cs5_1_0 ci5_1_0
  intro n;fin_cases n
  · exact c5_1_0_0
  · exact c5_1_0_1
  · exact c5_1_0_2
  · exact c5_1_0_3
  · exact c5_1_0_4
  · exact c5_1_0_5
  · exact c5_1_0_6
  · exact c5_1_0_7
  · exact c5_1_0_8
  · exact c5_1_0_9
  · exact c5_1_0_10
  · exact c5_1_0_11
  · exact c5_1_0_12
theorem variation5_1_0 : dualCheck physical (table 5 1 0) (dir 5 1 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 5 1 0 n=true ∧ ∀ j,tangent 5 1 0 j n=true := by
    fin_cases n
    · exact v5_1_0_0
    · exact v5_1_0_1
    · exact v5_1_0_2
    · exact v5_1_0_3
    · exact v5_1_0_4
    · exact v5_1_0_5
    · exact v5_1_0_6
    · exact v5_1_0_7
    · exact v5_1_0_8
    · exact v5_1_0_9
    · exact v5_1_0_10
  exact variation_sound vs5_1_0 ds5_1_0 vi5_1_0 di5_1_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center5_1_0
#print axioms variation5_1_0
end HopfSpec.Round2kArc
