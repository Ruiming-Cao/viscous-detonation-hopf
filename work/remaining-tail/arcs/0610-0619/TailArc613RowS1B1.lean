import TailArc613RowS1B1Start
namespace HopfSpec.TailArc613
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c1_1_6 : cc 1 1 6=true := by decide +kernel
theorem c1_1_7 : cc 1 1 7=true := by decide +kernel
theorem c1_1_8 : cc 1 1 8=true := by decide +kernel
theorem c1_1_9 : cc 1 1 9=true := by decide +kernel
theorem c1_1_10 : cc 1 1 10=true := by decide +kernel
theorem c1_1_11 : cc 1 1 11=true := by decide +kernel
theorem c1_1_12 : cc 1 1 12=true := by decide +kernel
theorem c1_1_13 : cc 1 1 13=true := by decide +kernel
theorem c1_1_14 : cc 1 1 14=true := by decide +kernel
theorem c1_1_15 : cc 1 1 15=true := by decide +kernel
theorem c1_1_16 : cc 1 1 16=true := by decide +kernel
theorem c1_1_17 : cc 1 1 17=true := by decide +kernel
theorem center1_1 : Round2hTaylor.check physical (cTable 1 1) (1/32) 16 64 18 = true := by
  apply center_sound cs1_1 ci1_1
  intro n; fin_cases n
  · exact c1_1_0
  · exact c1_1_1
  · exact c1_1_2
  · exact c1_1_3
  · exact c1_1_4
  · exact c1_1_5
  · exact c1_1_6
  · exact c1_1_7
  · exact c1_1_8
  · exact c1_1_9
  · exact c1_1_10
  · exact c1_1_11
  · exact c1_1_12
  · exact c1_1_13
  · exact c1_1_14
  · exact c1_1_15
  · exact c1_1_16
  · exact c1_1_17
#print axioms center1_1
theorem v1_1_6 : vc 1 1 6=true ∧ ∀ j,tangent 1 1 j 6=true := by decide +kernel
theorem v1_1_7 : vc 1 1 7=true ∧ ∀ j,tangent 1 1 j 7=true := by decide +kernel
theorem v1_1_8 : vc 1 1 8=true ∧ ∀ j,tangent 1 1 j 8=true := by decide +kernel
theorem v1_1_9 : vc 1 1 9=true ∧ ∀ j,tangent 1 1 j 9=true := by decide +kernel
theorem variation1_1 : dualCheck physical (table 1 1) (dir 1 1) (1/32) 16 64 10 = true := by
  have h (n : Fin 10) : vc 1 1 n=true ∧ ∀ j,tangent 1 1 j n=true := by
    fin_cases n
    · exact v1_1_0
    · exact v1_1_1
    · exact v1_1_2
    · exact v1_1_3
    · exact v1_1_4
    · exact v1_1_5
    · exact v1_1_6
    · exact v1_1_7
    · exact v1_1_8
    · exact v1_1_9
  exact variation_sound vs1_1 ds1_1 vi1_1 di1_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation1_1
end HopfSpec.TailArc613
