import TailArc670RowS6B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c6_0_6 : cc 6 0 6=true := by decide +kernel
theorem c6_0_7 : cc 6 0 7=true := by decide +kernel
theorem c6_0_8 : cc 6 0 8=true := by decide +kernel
theorem c6_0_9 : cc 6 0 9=true := by decide +kernel
theorem c6_0_10 : cc 6 0 10=true := by decide +kernel
theorem c6_0_11 : cc 6 0 11=true := by decide +kernel
theorem c6_0_12 : cc 6 0 12=true := by decide +kernel
theorem center6_0 : Round2hTaylor.check physical (cTable 6 0) (1/64) 16 64 13 = true := by
  apply center_sound cs6_0 ci6_0
  intro n; fin_cases n
  · exact c6_0_0
  · exact c6_0_1
  · exact c6_0_2
  · exact c6_0_3
  · exact c6_0_4
  · exact c6_0_5
  · exact c6_0_6
  · exact c6_0_7
  · exact c6_0_8
  · exact c6_0_9
  · exact c6_0_10
  · exact c6_0_11
  · exact c6_0_12
#print axioms center6_0
theorem v6_0_6 : vc 6 0 6=true ∧ ∀ j,tangent 6 0 j 6=true := by decide +kernel
theorem v6_0_7 : vc 6 0 7=true ∧ ∀ j,tangent 6 0 j 7=true := by decide +kernel
theorem v6_0_8 : vc 6 0 8=true ∧ ∀ j,tangent 6 0 j 8=true := by decide +kernel
theorem v6_0_9 : vc 6 0 9=true ∧ ∀ j,tangent 6 0 j 9=true := by decide +kernel
theorem v6_0_10 : vc 6 0 10=true ∧ ∀ j,tangent 6 0 j 10=true := by decide +kernel
theorem v6_0_11 : vc 6 0 11=true ∧ ∀ j,tangent 6 0 j 11=true := by decide +kernel
theorem v6_0_12 : vc 6 0 12=true ∧ ∀ j,tangent 6 0 j 12=true := by decide +kernel
theorem variation6_0 : dualCheck physical (table 6 0) (dir 6 0) (1/32) 16 64 13 = true := by
  have h (n : Fin 13) : vc 6 0 n=true ∧ ∀ j,tangent 6 0 j n=true := by
    fin_cases n
    · exact v6_0_0
    · exact v6_0_1
    · exact v6_0_2
    · exact v6_0_3
    · exact v6_0_4
    · exact v6_0_5
    · exact v6_0_6
    · exact v6_0_7
    · exact v6_0_8
    · exact v6_0_9
    · exact v6_0_10
    · exact v6_0_11
    · exact v6_0_12
  exact variation_sound vs6_0 ds6_0 vi6_0 di6_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation6_0
end HopfSpec.TailArc670
