import Round2jRow3S2B0Start
namespace HopfSpec.Round2jArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c3_2_0_6 : cc 3 2 0 6=true := by decide +kernel
theorem v3_2_0_6 : vc 3 2 0 6=true ∧ ∀ j,tangent 3 2 0 j 6=true := by decide +kernel
theorem c3_2_0_7 : cc 3 2 0 7=true := by decide +kernel
theorem v3_2_0_7 : vc 3 2 0 7=true ∧ ∀ j,tangent 3 2 0 j 7=true := by decide +kernel
theorem c3_2_0_8 : cc 3 2 0 8=true := by decide +kernel
theorem v3_2_0_8 : vc 3 2 0 8=true ∧ ∀ j,tangent 3 2 0 j 8=true := by decide +kernel
theorem c3_2_0_9 : cc 3 2 0 9=true := by decide +kernel
theorem v3_2_0_9 : vc 3 2 0 9=true ∧ ∀ j,tangent 3 2 0 j 9=true := by decide +kernel
theorem c3_2_0_10 : cc 3 2 0 10=true := by decide +kernel
theorem v3_2_0_10 : vc 3 2 0 10=true ∧ ∀ j,tangent 3 2 0 j 10=true := by decide +kernel
theorem c3_2_0_11 : cc 3 2 0 11=true := by decide +kernel
theorem c3_2_0_12 : cc 3 2 0 12=true := by decide +kernel
theorem center3_2_0 : Round2hTaylor.check physical (cTable 3 2 0) (1/32) 16 64 13=true := by
  apply center_sound cs3_2_0 ci3_2_0
  intro n;fin_cases n
  · exact c3_2_0_0
  · exact c3_2_0_1
  · exact c3_2_0_2
  · exact c3_2_0_3
  · exact c3_2_0_4
  · exact c3_2_0_5
  · exact c3_2_0_6
  · exact c3_2_0_7
  · exact c3_2_0_8
  · exact c3_2_0_9
  · exact c3_2_0_10
  · exact c3_2_0_11
  · exact c3_2_0_12
theorem variation3_2_0 : dualCheck physical (table 3 2 0) (dir 3 2 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 3 2 0 n=true ∧ ∀ j,tangent 3 2 0 j n=true := by
    fin_cases n
    · exact v3_2_0_0
    · exact v3_2_0_1
    · exact v3_2_0_2
    · exact v3_2_0_3
    · exact v3_2_0_4
    · exact v3_2_0_5
    · exact v3_2_0_6
    · exact v3_2_0_7
    · exact v3_2_0_8
    · exact v3_2_0_9
    · exact v3_2_0_10
  exact variation_sound vs3_2_0 ds3_2_0 vi3_2_0 di3_2_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center3_2_0
#print axioms variation3_2_0
end HopfSpec.Round2jArc
