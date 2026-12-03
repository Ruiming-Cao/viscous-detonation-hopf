import TailArc670RowS4B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c4_1_6 : cc 4 1 6=true := by decide +kernel
theorem c4_1_7 : cc 4 1 7=true := by decide +kernel
theorem c4_1_8 : cc 4 1 8=true := by decide +kernel
theorem c4_1_9 : cc 4 1 9=true := by decide +kernel
theorem c4_1_10 : cc 4 1 10=true := by decide +kernel
theorem c4_1_11 : cc 4 1 11=true := by decide +kernel
theorem c4_1_12 : cc 4 1 12=true := by decide +kernel
theorem c4_1_13 : cc 4 1 13=true := by decide +kernel
theorem center4_1 : Round2hTaylor.check physical (cTable 4 1) (1/64) 16 64 14 = true := by
  apply center_sound cs4_1 ci4_1
  intro n; fin_cases n
  · exact c4_1_0
  · exact c4_1_1
  · exact c4_1_2
  · exact c4_1_3
  · exact c4_1_4
  · exact c4_1_5
  · exact c4_1_6
  · exact c4_1_7
  · exact c4_1_8
  · exact c4_1_9
  · exact c4_1_10
  · exact c4_1_11
  · exact c4_1_12
  · exact c4_1_13
#print axioms center4_1
theorem v4_1_6 : vc 4 1 6=true ∧ ∀ j,tangent 4 1 j 6=true := by decide +kernel
theorem v4_1_7 : vc 4 1 7=true ∧ ∀ j,tangent 4 1 j 7=true := by decide +kernel
theorem v4_1_8 : vc 4 1 8=true ∧ ∀ j,tangent 4 1 j 8=true := by decide +kernel
theorem v4_1_9 : vc 4 1 9=true ∧ ∀ j,tangent 4 1 j 9=true := by decide +kernel
theorem v4_1_10 : vc 4 1 10=true ∧ ∀ j,tangent 4 1 j 10=true := by decide +kernel
theorem v4_1_11 : vc 4 1 11=true ∧ ∀ j,tangent 4 1 j 11=true := by decide +kernel
theorem v4_1_12 : vc 4 1 12=true ∧ ∀ j,tangent 4 1 j 12=true := by decide +kernel
theorem v4_1_13 : vc 4 1 13=true ∧ ∀ j,tangent 4 1 j 13=true := by decide +kernel
theorem variation4_1 : dualCheck physical (table 4 1) (dir 4 1) (1/32) 16 64 14 = true := by
  have h (n : Fin 14) : vc 4 1 n=true ∧ ∀ j,tangent 4 1 j n=true := by
    fin_cases n
    · exact v4_1_0
    · exact v4_1_1
    · exact v4_1_2
    · exact v4_1_3
    · exact v4_1_4
    · exact v4_1_5
    · exact v4_1_6
    · exact v4_1_7
    · exact v4_1_8
    · exact v4_1_9
    · exact v4_1_10
    · exact v4_1_11
    · exact v4_1_12
    · exact v4_1_13
  exact variation_sound vs4_1 ds4_1 vi4_1 di4_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation4_1
end HopfSpec.TailArc670
