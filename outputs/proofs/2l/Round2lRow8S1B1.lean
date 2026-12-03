import Round2lRow8S1B1Start
namespace HopfSpec.Round2lArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c8_1_1_6 : cc 8 1 1 6=true := by decide +kernel
theorem v8_1_1_6 : vc 8 1 1 6=true ∧ ∀ j,tangent 8 1 1 j 6=true := by decide +kernel
theorem c8_1_1_7 : cc 8 1 1 7=true := by decide +kernel
theorem v8_1_1_7 : vc 8 1 1 7=true ∧ ∀ j,tangent 8 1 1 j 7=true := by decide +kernel
theorem c8_1_1_8 : cc 8 1 1 8=true := by decide +kernel
theorem v8_1_1_8 : vc 8 1 1 8=true ∧ ∀ j,tangent 8 1 1 j 8=true := by decide +kernel
theorem c8_1_1_9 : cc 8 1 1 9=true := by decide +kernel
theorem v8_1_1_9 : vc 8 1 1 9=true ∧ ∀ j,tangent 8 1 1 j 9=true := by decide +kernel
theorem c8_1_1_10 : cc 8 1 1 10=true := by decide +kernel
theorem v8_1_1_10 : vc 8 1 1 10=true ∧ ∀ j,tangent 8 1 1 j 10=true := by decide +kernel
theorem c8_1_1_11 : cc 8 1 1 11=true := by decide +kernel
theorem v8_1_1_11 : vc 8 1 1 11=true ∧ ∀ j,tangent 8 1 1 j 11=true := by decide +kernel
theorem c8_1_1_12 : cc 8 1 1 12=true := by decide +kernel
theorem c8_1_1_13 : cc 8 1 1 13=true := by decide +kernel
theorem center8_1_1 : Round2hTaylor.check physical (cTable 8 1 1) (1/32) 16 64 14=true := by
  apply center_sound cs8_1_1 ci8_1_1
  intro n;fin_cases n
  · exact c8_1_1_0
  · exact c8_1_1_1
  · exact c8_1_1_2
  · exact c8_1_1_3
  · exact c8_1_1_4
  · exact c8_1_1_5
  · exact c8_1_1_6
  · exact c8_1_1_7
  · exact c8_1_1_8
  · exact c8_1_1_9
  · exact c8_1_1_10
  · exact c8_1_1_11
  · exact c8_1_1_12
  · exact c8_1_1_13
theorem variation8_1_1 : dualCheck physical (table 8 1 1) (dir 8 1 1) (1/32) 16 64 12=true := by
  have h (n : Fin 12) : vc 8 1 1 n=true ∧ ∀ j,tangent 8 1 1 j n=true := by
    fin_cases n
    · exact v8_1_1_0
    · exact v8_1_1_1
    · exact v8_1_1_2
    · exact v8_1_1_3
    · exact v8_1_1_4
    · exact v8_1_1_5
    · exact v8_1_1_6
    · exact v8_1_1_7
    · exact v8_1_1_8
    · exact v8_1_1_9
    · exact v8_1_1_10
    · exact v8_1_1_11
  exact variation_sound vs8_1_1 ds8_1_1 vi8_1_1 di8_1_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center8_1_1
#print axioms variation8_1_1
end HopfSpec.Round2lArc
