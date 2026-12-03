import Round2lRow9S6B1Start
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c9_6_1_6 : cc 9 6 1 6=true := by decide +kernel
theorem v9_6_1_6 : vc 9 6 1 6=true ∧ ∀ j,tangent 9 6 1 j 6=true := by decide +kernel
theorem c9_6_1_7 : cc 9 6 1 7=true := by decide +kernel
theorem v9_6_1_7 : vc 9 6 1 7=true ∧ ∀ j,tangent 9 6 1 j 7=true := by decide +kernel
theorem c9_6_1_8 : cc 9 6 1 8=true := by decide +kernel
theorem v9_6_1_8 : vc 9 6 1 8=true ∧ ∀ j,tangent 9 6 1 j 8=true := by decide +kernel
theorem c9_6_1_9 : cc 9 6 1 9=true := by decide +kernel
theorem v9_6_1_9 : vc 9 6 1 9=true ∧ ∀ j,tangent 9 6 1 j 9=true := by decide +kernel
theorem c9_6_1_10 : cc 9 6 1 10=true := by decide +kernel
theorem v9_6_1_10 : vc 9 6 1 10=true ∧ ∀ j,tangent 9 6 1 j 10=true := by decide +kernel
theorem c9_6_1_11 : cc 9 6 1 11=true := by decide +kernel
theorem v9_6_1_11 : vc 9 6 1 11=true ∧ ∀ j,tangent 9 6 1 j 11=true := by decide +kernel
theorem c9_6_1_12 : cc 9 6 1 12=true := by decide +kernel
theorem c9_6_1_13 : cc 9 6 1 13=true := by decide +kernel
theorem center9_6_1 : Round2hTaylor.check physical (cTable 9 6 1) (1/32) 16 64 14=true := by
  apply center_sound cs9_6_1 ci9_6_1
  intro n;fin_cases n
  · exact c9_6_1_0
  · exact c9_6_1_1
  · exact c9_6_1_2
  · exact c9_6_1_3
  · exact c9_6_1_4
  · exact c9_6_1_5
  · exact c9_6_1_6
  · exact c9_6_1_7
  · exact c9_6_1_8
  · exact c9_6_1_9
  · exact c9_6_1_10
  · exact c9_6_1_11
  · exact c9_6_1_12
  · exact c9_6_1_13
theorem variation9_6_1 : dualCheck physical (table 9 6 1) (dir 9 6 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 9 6 1 n=true ∧ ∀ j,tangent 9 6 1 j n=true := by
    fin_cases n
    · exact v9_6_1_0
    · exact v9_6_1_1
    · exact v9_6_1_2
    · exact v9_6_1_3
    · exact v9_6_1_4
    · exact v9_6_1_5
    · exact v9_6_1_6
    · exact v9_6_1_7
    · exact v9_6_1_8
    · exact v9_6_1_9
    · exact v9_6_1_10
    · exact v9_6_1_11
  exact variation_sound vs9_6_1 ds9_6_1 vi9_6_1 di9_6_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center9_6_1
#print axioms variation9_6_1
end HopfSpec.Round2lArc
