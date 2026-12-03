import Round2lRow5S3B1Start
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c5_3_1_6 : cc 5 3 1 6=true := by decide +kernel
theorem v5_3_1_6 : vc 5 3 1 6=true ∧ ∀ j,tangent 5 3 1 j 6=true := by decide +kernel
theorem c5_3_1_7 : cc 5 3 1 7=true := by decide +kernel
theorem v5_3_1_7 : vc 5 3 1 7=true ∧ ∀ j,tangent 5 3 1 j 7=true := by decide +kernel
theorem c5_3_1_8 : cc 5 3 1 8=true := by decide +kernel
theorem v5_3_1_8 : vc 5 3 1 8=true ∧ ∀ j,tangent 5 3 1 j 8=true := by decide +kernel
theorem c5_3_1_9 : cc 5 3 1 9=true := by decide +kernel
theorem v5_3_1_9 : vc 5 3 1 9=true ∧ ∀ j,tangent 5 3 1 j 9=true := by decide +kernel
theorem c5_3_1_10 : cc 5 3 1 10=true := by decide +kernel
theorem v5_3_1_10 : vc 5 3 1 10=true ∧ ∀ j,tangent 5 3 1 j 10=true := by decide +kernel
theorem c5_3_1_11 : cc 5 3 1 11=true := by decide +kernel
theorem v5_3_1_11 : vc 5 3 1 11=true ∧ ∀ j,tangent 5 3 1 j 11=true := by decide +kernel
theorem c5_3_1_12 : cc 5 3 1 12=true := by decide +kernel
theorem c5_3_1_13 : cc 5 3 1 13=true := by decide +kernel
theorem center5_3_1 : Round2hTaylor.check physical (cTable 5 3 1) (1/32) 16 64 14=true := by
  apply center_sound cs5_3_1 ci5_3_1
  intro n;fin_cases n
  · exact c5_3_1_0
  · exact c5_3_1_1
  · exact c5_3_1_2
  · exact c5_3_1_3
  · exact c5_3_1_4
  · exact c5_3_1_5
  · exact c5_3_1_6
  · exact c5_3_1_7
  · exact c5_3_1_8
  · exact c5_3_1_9
  · exact c5_3_1_10
  · exact c5_3_1_11
  · exact c5_3_1_12
  · exact c5_3_1_13
theorem variation5_3_1 : dualCheck physical (table 5 3 1) (dir 5 3 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 5 3 1 n=true ∧ ∀ j,tangent 5 3 1 j n=true := by
    fin_cases n
    · exact v5_3_1_0
    · exact v5_3_1_1
    · exact v5_3_1_2
    · exact v5_3_1_3
    · exact v5_3_1_4
    · exact v5_3_1_5
    · exact v5_3_1_6
    · exact v5_3_1_7
    · exact v5_3_1_8
    · exact v5_3_1_9
    · exact v5_3_1_10
    · exact v5_3_1_11
  exact variation_sound vs5_3_1 ds5_3_1 vi5_3_1 di5_3_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center5_3_1
#print axioms variation5_3_1
end HopfSpec.Round2lArc
