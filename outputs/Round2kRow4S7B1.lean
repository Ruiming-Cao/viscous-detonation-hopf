import Round2kRow4S7B1Start
namespace HopfSpec.Round2kArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c4_7_1_6 : cc 4 7 1 6=true := by decide +kernel
theorem v4_7_1_6 : vc 4 7 1 6=true ∧ ∀ j,tangent 4 7 1 j 6=true := by decide +kernel
theorem c4_7_1_7 : cc 4 7 1 7=true := by decide +kernel
theorem v4_7_1_7 : vc 4 7 1 7=true ∧ ∀ j,tangent 4 7 1 j 7=true := by decide +kernel
theorem c4_7_1_8 : cc 4 7 1 8=true := by decide +kernel
theorem v4_7_1_8 : vc 4 7 1 8=true ∧ ∀ j,tangent 4 7 1 j 8=true := by decide +kernel
theorem c4_7_1_9 : cc 4 7 1 9=true := by decide +kernel
theorem v4_7_1_9 : vc 4 7 1 9=true ∧ ∀ j,tangent 4 7 1 j 9=true := by decide +kernel
theorem c4_7_1_10 : cc 4 7 1 10=true := by decide +kernel
theorem v4_7_1_10 : vc 4 7 1 10=true ∧ ∀ j,tangent 4 7 1 j 10=true := by decide +kernel
theorem c4_7_1_11 : cc 4 7 1 11=true := by decide +kernel
theorem v4_7_1_11 : vc 4 7 1 11=true ∧ ∀ j,tangent 4 7 1 j 11=true := by decide +kernel
theorem c4_7_1_12 : cc 4 7 1 12=true := by decide +kernel
theorem c4_7_1_13 : cc 4 7 1 13=true := by decide +kernel
theorem center4_7_1 : Round2hTaylor.check physical (cTable 4 7 1) (1/32) 16 64 14=true := by
  apply center_sound cs4_7_1 ci4_7_1
  intro n;fin_cases n
  · exact c4_7_1_0
  · exact c4_7_1_1
  · exact c4_7_1_2
  · exact c4_7_1_3
  · exact c4_7_1_4
  · exact c4_7_1_5
  · exact c4_7_1_6
  · exact c4_7_1_7
  · exact c4_7_1_8
  · exact c4_7_1_9
  · exact c4_7_1_10
  · exact c4_7_1_11
  · exact c4_7_1_12
  · exact c4_7_1_13
theorem variation4_7_1 : dualCheck physical (table 4 7 1) (dir 4 7 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 4 7 1 n=true ∧ ∀ j,tangent 4 7 1 j n=true := by
    fin_cases n
    · exact v4_7_1_0
    · exact v4_7_1_1
    · exact v4_7_1_2
    · exact v4_7_1_3
    · exact v4_7_1_4
    · exact v4_7_1_5
    · exact v4_7_1_6
    · exact v4_7_1_7
    · exact v4_7_1_8
    · exact v4_7_1_9
    · exact v4_7_1_10
    · exact v4_7_1_11
  exact variation_sound vs4_7_1 ds4_7_1 vi4_7_1 di4_7_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center4_7_1
#print axioms variation4_7_1
end HopfSpec.Round2kArc
