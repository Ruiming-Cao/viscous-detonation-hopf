import TailArc613RowS7B1Start
namespace HopfSpec.TailArc613
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c7_1_6 : cc 7 1 6=true := by decide +kernel
theorem c7_1_7 : cc 7 1 7=true := by decide +kernel
theorem c7_1_8 : cc 7 1 8=true := by decide +kernel
theorem c7_1_9 : cc 7 1 9=true := by decide +kernel
theorem c7_1_10 : cc 7 1 10=true := by decide +kernel
theorem c7_1_11 : cc 7 1 11=true := by decide +kernel
theorem c7_1_12 : cc 7 1 12=true := by decide +kernel
theorem c7_1_13 : cc 7 1 13=true := by decide +kernel
theorem c7_1_14 : cc 7 1 14=true := by decide +kernel
theorem c7_1_15 : cc 7 1 15=true := by decide +kernel
theorem c7_1_16 : cc 7 1 16=true := by decide +kernel
theorem c7_1_17 : cc 7 1 17=true := by decide +kernel
theorem center7_1 : Round2hTaylor.check physical (cTable 7 1) (1/32) 16 64 18 = true := by
  apply center_sound cs7_1 ci7_1
  intro n; fin_cases n
  · exact c7_1_0
  · exact c7_1_1
  · exact c7_1_2
  · exact c7_1_3
  · exact c7_1_4
  · exact c7_1_5
  · exact c7_1_6
  · exact c7_1_7
  · exact c7_1_8
  · exact c7_1_9
  · exact c7_1_10
  · exact c7_1_11
  · exact c7_1_12
  · exact c7_1_13
  · exact c7_1_14
  · exact c7_1_15
  · exact c7_1_16
  · exact c7_1_17
#print axioms center7_1
theorem v7_1_6 : vc 7 1 6=true ∧ ∀ j,tangent 7 1 j 6=true := by decide +kernel
theorem v7_1_7 : vc 7 1 7=true ∧ ∀ j,tangent 7 1 j 7=true := by decide +kernel
theorem v7_1_8 : vc 7 1 8=true ∧ ∀ j,tangent 7 1 j 8=true := by decide +kernel
theorem v7_1_9 : vc 7 1 9=true ∧ ∀ j,tangent 7 1 j 9=true := by decide +kernel
theorem variation7_1 : dualCheck physical (table 7 1) (dir 7 1) (1/32) 16 64 10 = true := by
  have h (n : Fin 10) : vc 7 1 n=true ∧ ∀ j,tangent 7 1 j n=true := by
    fin_cases n
    · exact v7_1_0
    · exact v7_1_1
    · exact v7_1_2
    · exact v7_1_3
    · exact v7_1_4
    · exact v7_1_5
    · exact v7_1_6
    · exact v7_1_7
    · exact v7_1_8
    · exact v7_1_9
  exact variation_sound vs7_1 ds7_1 vi7_1 di7_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation7_1
end HopfSpec.TailArc613
