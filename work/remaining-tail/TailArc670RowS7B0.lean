import TailArc670RowS7B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c7_0_6 : cc 7 0 6=true := by decide +kernel
theorem c7_0_7 : cc 7 0 7=true := by decide +kernel
theorem c7_0_8 : cc 7 0 8=true := by decide +kernel
theorem c7_0_9 : cc 7 0 9=true := by decide +kernel
theorem c7_0_10 : cc 7 0 10=true := by decide +kernel
theorem c7_0_11 : cc 7 0 11=true := by decide +kernel
theorem c7_0_12 : cc 7 0 12=true := by decide +kernel
theorem center7_0 : Round2hTaylor.check physical (cTable 7 0) (1/64) 16 64 13 = true := by
  apply center_sound cs7_0 ci7_0
  intro n; fin_cases n
  · exact c7_0_0
  · exact c7_0_1
  · exact c7_0_2
  · exact c7_0_3
  · exact c7_0_4
  · exact c7_0_5
  · exact c7_0_6
  · exact c7_0_7
  · exact c7_0_8
  · exact c7_0_9
  · exact c7_0_10
  · exact c7_0_11
  · exact c7_0_12
#print axioms center7_0
theorem v7_0_6 : vc 7 0 6=true ∧ ∀ j,tangent 7 0 j 6=true := by decide +kernel
theorem v7_0_7 : vc 7 0 7=true ∧ ∀ j,tangent 7 0 j 7=true := by decide +kernel
theorem v7_0_8 : vc 7 0 8=true ∧ ∀ j,tangent 7 0 j 8=true := by decide +kernel
theorem v7_0_9 : vc 7 0 9=true ∧ ∀ j,tangent 7 0 j 9=true := by decide +kernel
theorem v7_0_10 : vc 7 0 10=true ∧ ∀ j,tangent 7 0 j 10=true := by decide +kernel
theorem v7_0_11 : vc 7 0 11=true ∧ ∀ j,tangent 7 0 j 11=true := by decide +kernel
theorem v7_0_12 : vc 7 0 12=true ∧ ∀ j,tangent 7 0 j 12=true := by decide +kernel
theorem variation7_0 : dualCheck physical (table 7 0) (dir 7 0) (1/32) 16 64 13 = true := by
  have h (n : Fin 13) : vc 7 0 n=true ∧ ∀ j,tangent 7 0 j n=true := by
    fin_cases n
    · exact v7_0_0
    · exact v7_0_1
    · exact v7_0_2
    · exact v7_0_3
    · exact v7_0_4
    · exact v7_0_5
    · exact v7_0_6
    · exact v7_0_7
    · exact v7_0_8
    · exact v7_0_9
    · exact v7_0_10
    · exact v7_0_11
    · exact v7_0_12
  exact variation_sound vs7_0 ds7_0 vi7_0 di7_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation7_0
end HopfSpec.TailArc670
