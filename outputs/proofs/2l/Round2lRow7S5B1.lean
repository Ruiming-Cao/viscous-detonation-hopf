import Round2lRow7S5B1Start
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c7_5_1_6 : cc 7 5 1 6=true := by decide +kernel
theorem v7_5_1_6 : vc 7 5 1 6=true ∧ ∀ j,tangent 7 5 1 j 6=true := by decide +kernel
theorem c7_5_1_7 : cc 7 5 1 7=true := by decide +kernel
theorem v7_5_1_7 : vc 7 5 1 7=true ∧ ∀ j,tangent 7 5 1 j 7=true := by decide +kernel
theorem c7_5_1_8 : cc 7 5 1 8=true := by decide +kernel
theorem v7_5_1_8 : vc 7 5 1 8=true ∧ ∀ j,tangent 7 5 1 j 8=true := by decide +kernel
theorem c7_5_1_9 : cc 7 5 1 9=true := by decide +kernel
theorem v7_5_1_9 : vc 7 5 1 9=true ∧ ∀ j,tangent 7 5 1 j 9=true := by decide +kernel
theorem c7_5_1_10 : cc 7 5 1 10=true := by decide +kernel
theorem v7_5_1_10 : vc 7 5 1 10=true ∧ ∀ j,tangent 7 5 1 j 10=true := by decide +kernel
theorem c7_5_1_11 : cc 7 5 1 11=true := by decide +kernel
theorem v7_5_1_11 : vc 7 5 1 11=true ∧ ∀ j,tangent 7 5 1 j 11=true := by decide +kernel
theorem c7_5_1_12 : cc 7 5 1 12=true := by decide +kernel
theorem c7_5_1_13 : cc 7 5 1 13=true := by decide +kernel
theorem center7_5_1 : Round2hTaylor.check physical (cTable 7 5 1) (1/32) 16 64 14=true := by
  apply center_sound cs7_5_1 ci7_5_1
  intro n;fin_cases n
  · exact c7_5_1_0
  · exact c7_5_1_1
  · exact c7_5_1_2
  · exact c7_5_1_3
  · exact c7_5_1_4
  · exact c7_5_1_5
  · exact c7_5_1_6
  · exact c7_5_1_7
  · exact c7_5_1_8
  · exact c7_5_1_9
  · exact c7_5_1_10
  · exact c7_5_1_11
  · exact c7_5_1_12
  · exact c7_5_1_13
theorem variation7_5_1 : dualCheck physical (table 7 5 1) (dir 7 5 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 7 5 1 n=true ∧ ∀ j,tangent 7 5 1 j n=true := by
    fin_cases n
    · exact v7_5_1_0
    · exact v7_5_1_1
    · exact v7_5_1_2
    · exact v7_5_1_3
    · exact v7_5_1_4
    · exact v7_5_1_5
    · exact v7_5_1_6
    · exact v7_5_1_7
    · exact v7_5_1_8
    · exact v7_5_1_9
    · exact v7_5_1_10
    · exact v7_5_1_11
  exact variation_sound vs7_5_1 ds7_5_1 vi7_5_1 di7_5_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center7_5_1
#print axioms variation7_5_1
end HopfSpec.Round2lArc
