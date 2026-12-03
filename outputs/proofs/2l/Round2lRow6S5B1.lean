import Round2lRow6S5B1Start
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c6_5_1_6 : cc 6 5 1 6=true := by decide +kernel
theorem v6_5_1_6 : vc 6 5 1 6=true ∧ ∀ j,tangent 6 5 1 j 6=true := by decide +kernel
theorem c6_5_1_7 : cc 6 5 1 7=true := by decide +kernel
theorem v6_5_1_7 : vc 6 5 1 7=true ∧ ∀ j,tangent 6 5 1 j 7=true := by decide +kernel
theorem c6_5_1_8 : cc 6 5 1 8=true := by decide +kernel
theorem v6_5_1_8 : vc 6 5 1 8=true ∧ ∀ j,tangent 6 5 1 j 8=true := by decide +kernel
theorem c6_5_1_9 : cc 6 5 1 9=true := by decide +kernel
theorem v6_5_1_9 : vc 6 5 1 9=true ∧ ∀ j,tangent 6 5 1 j 9=true := by decide +kernel
theorem c6_5_1_10 : cc 6 5 1 10=true := by decide +kernel
theorem v6_5_1_10 : vc 6 5 1 10=true ∧ ∀ j,tangent 6 5 1 j 10=true := by decide +kernel
theorem c6_5_1_11 : cc 6 5 1 11=true := by decide +kernel
theorem v6_5_1_11 : vc 6 5 1 11=true ∧ ∀ j,tangent 6 5 1 j 11=true := by decide +kernel
theorem c6_5_1_12 : cc 6 5 1 12=true := by decide +kernel
theorem c6_5_1_13 : cc 6 5 1 13=true := by decide +kernel
theorem center6_5_1 : Round2hTaylor.check physical (cTable 6 5 1) (1/32) 16 64 14=true := by
  apply center_sound cs6_5_1 ci6_5_1
  intro n;fin_cases n
  · exact c6_5_1_0
  · exact c6_5_1_1
  · exact c6_5_1_2
  · exact c6_5_1_3
  · exact c6_5_1_4
  · exact c6_5_1_5
  · exact c6_5_1_6
  · exact c6_5_1_7
  · exact c6_5_1_8
  · exact c6_5_1_9
  · exact c6_5_1_10
  · exact c6_5_1_11
  · exact c6_5_1_12
  · exact c6_5_1_13
theorem variation6_5_1 : dualCheck physical (table 6 5 1) (dir 6 5 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 6 5 1 n=true ∧ ∀ j,tangent 6 5 1 j n=true := by
    fin_cases n
    · exact v6_5_1_0
    · exact v6_5_1_1
    · exact v6_5_1_2
    · exact v6_5_1_3
    · exact v6_5_1_4
    · exact v6_5_1_5
    · exact v6_5_1_6
    · exact v6_5_1_7
    · exact v6_5_1_8
    · exact v6_5_1_9
    · exact v6_5_1_10
    · exact v6_5_1_11
  exact variation_sound vs6_5_1 ds6_5_1 vi6_5_1 di6_5_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center6_5_1
#print axioms variation6_5_1
end HopfSpec.Round2lArc
