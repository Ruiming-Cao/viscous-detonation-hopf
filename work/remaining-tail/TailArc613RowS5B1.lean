import TailArc613RowS5B1Start
namespace HopfSpec.TailArc613
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c5_1_6 : cc 5 1 6=true := by decide +kernel
theorem c5_1_7 : cc 5 1 7=true := by decide +kernel
theorem c5_1_8 : cc 5 1 8=true := by decide +kernel
theorem c5_1_9 : cc 5 1 9=true := by decide +kernel
theorem c5_1_10 : cc 5 1 10=true := by decide +kernel
theorem c5_1_11 : cc 5 1 11=true := by decide +kernel
theorem c5_1_12 : cc 5 1 12=true := by decide +kernel
theorem c5_1_13 : cc 5 1 13=true := by decide +kernel
theorem c5_1_14 : cc 5 1 14=true := by decide +kernel
theorem c5_1_15 : cc 5 1 15=true := by decide +kernel
theorem c5_1_16 : cc 5 1 16=true := by decide +kernel
theorem c5_1_17 : cc 5 1 17=true := by decide +kernel
theorem center5_1 : Round2hTaylor.check physical (cTable 5 1) (1/32) 16 64 18 = true := by
  apply center_sound cs5_1 ci5_1
  intro n; fin_cases n
  · exact c5_1_0
  · exact c5_1_1
  · exact c5_1_2
  · exact c5_1_3
  · exact c5_1_4
  · exact c5_1_5
  · exact c5_1_6
  · exact c5_1_7
  · exact c5_1_8
  · exact c5_1_9
  · exact c5_1_10
  · exact c5_1_11
  · exact c5_1_12
  · exact c5_1_13
  · exact c5_1_14
  · exact c5_1_15
  · exact c5_1_16
  · exact c5_1_17
#print axioms center5_1
theorem v5_1_6 : vc 5 1 6=true ∧ ∀ j,tangent 5 1 j 6=true := by decide +kernel
theorem v5_1_7 : vc 5 1 7=true ∧ ∀ j,tangent 5 1 j 7=true := by decide +kernel
theorem v5_1_8 : vc 5 1 8=true ∧ ∀ j,tangent 5 1 j 8=true := by decide +kernel
theorem v5_1_9 : vc 5 1 9=true ∧ ∀ j,tangent 5 1 j 9=true := by decide +kernel
theorem variation5_1 : dualCheck physical (table 5 1) (dir 5 1) (1/32) 16 64 10 = true := by
  have h (n : Fin 10) : vc 5 1 n=true ∧ ∀ j,tangent 5 1 j n=true := by
    fin_cases n
    · exact v5_1_0
    · exact v5_1_1
    · exact v5_1_2
    · exact v5_1_3
    · exact v5_1_4
    · exact v5_1_5
    · exact v5_1_6
    · exact v5_1_7
    · exact v5_1_8
    · exact v5_1_9
  exact variation_sound vs5_1 ds5_1 vi5_1 di5_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation5_1
end HopfSpec.TailArc613
