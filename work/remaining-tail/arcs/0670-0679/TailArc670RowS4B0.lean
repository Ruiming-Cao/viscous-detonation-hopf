import TailArc670RowS4B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c4_0_6 : cc 4 0 6=true := by decide +kernel
theorem c4_0_7 : cc 4 0 7=true := by decide +kernel
theorem c4_0_8 : cc 4 0 8=true := by decide +kernel
theorem c4_0_9 : cc 4 0 9=true := by decide +kernel
theorem c4_0_10 : cc 4 0 10=true := by decide +kernel
theorem c4_0_11 : cc 4 0 11=true := by decide +kernel
theorem c4_0_12 : cc 4 0 12=true := by decide +kernel
theorem center4_0 : Round2hTaylor.check physical (cTable 4 0) (1/64) 16 64 13 = true := by
  apply center_sound cs4_0 ci4_0
  intro n; fin_cases n
  · exact c4_0_0
  · exact c4_0_1
  · exact c4_0_2
  · exact c4_0_3
  · exact c4_0_4
  · exact c4_0_5
  · exact c4_0_6
  · exact c4_0_7
  · exact c4_0_8
  · exact c4_0_9
  · exact c4_0_10
  · exact c4_0_11
  · exact c4_0_12
#print axioms center4_0
theorem v4_0_6 : vc 4 0 6=true ∧ ∀ j,tangent 4 0 j 6=true := by decide +kernel
theorem v4_0_7 : vc 4 0 7=true ∧ ∀ j,tangent 4 0 j 7=true := by decide +kernel
theorem v4_0_8 : vc 4 0 8=true ∧ ∀ j,tangent 4 0 j 8=true := by decide +kernel
theorem v4_0_9 : vc 4 0 9=true ∧ ∀ j,tangent 4 0 j 9=true := by decide +kernel
theorem v4_0_10 : vc 4 0 10=true ∧ ∀ j,tangent 4 0 j 10=true := by decide +kernel
theorem v4_0_11 : vc 4 0 11=true ∧ ∀ j,tangent 4 0 j 11=true := by decide +kernel
theorem v4_0_12 : vc 4 0 12=true ∧ ∀ j,tangent 4 0 j 12=true := by decide +kernel
theorem variation4_0 : dualCheck physical (table 4 0) (dir 4 0) (1/32) 16 64 13 = true := by
  have h (n : Fin 13) : vc 4 0 n=true ∧ ∀ j,tangent 4 0 j n=true := by
    fin_cases n
    · exact v4_0_0
    · exact v4_0_1
    · exact v4_0_2
    · exact v4_0_3
    · exact v4_0_4
    · exact v4_0_5
    · exact v4_0_6
    · exact v4_0_7
    · exact v4_0_8
    · exact v4_0_9
    · exact v4_0_10
    · exact v4_0_11
    · exact v4_0_12
  exact variation_sound vs4_0 ds4_0 vi4_0 di4_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation4_0
end HopfSpec.TailArc670
