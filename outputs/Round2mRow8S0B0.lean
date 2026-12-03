import Round2mRow8S0B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c8_0_0_6 : cc 8 0 0 6=true := by decide +kernel
theorem v8_0_0_6 : vc 8 0 0 6=true ∧ ∀ j,tangent 8 0 0 j 6=true := by decide +kernel
theorem c8_0_0_7 : cc 8 0 0 7=true := by decide +kernel
theorem v8_0_0_7 : vc 8 0 0 7=true ∧ ∀ j,tangent 8 0 0 j 7=true := by decide +kernel
theorem c8_0_0_8 : cc 8 0 0 8=true := by decide +kernel
theorem v8_0_0_8 : vc 8 0 0 8=true ∧ ∀ j,tangent 8 0 0 j 8=true := by decide +kernel
theorem c8_0_0_9 : cc 8 0 0 9=true := by decide +kernel
theorem v8_0_0_9 : vc 8 0 0 9=true ∧ ∀ j,tangent 8 0 0 j 9=true := by decide +kernel
theorem c8_0_0_10 : cc 8 0 0 10=true := by decide +kernel
theorem v8_0_0_10 : vc 8 0 0 10=true ∧ ∀ j,tangent 8 0 0 j 10=true := by decide +kernel
theorem c8_0_0_11 : cc 8 0 0 11=true := by decide +kernel
theorem c8_0_0_12 : cc 8 0 0 12=true := by decide +kernel
theorem center8_0_0 : Round2hTaylor.check physical (cTable 8 0 0) (1/32) 16 64 13=true := by
  apply center_sound cs8_0_0 ci8_0_0
  intro n;fin_cases n
  · exact c8_0_0_0
  · exact c8_0_0_1
  · exact c8_0_0_2
  · exact c8_0_0_3
  · exact c8_0_0_4
  · exact c8_0_0_5
  · exact c8_0_0_6
  · exact c8_0_0_7
  · exact c8_0_0_8
  · exact c8_0_0_9
  · exact c8_0_0_10
  · exact c8_0_0_11
  · exact c8_0_0_12
theorem variation8_0_0 : dualCheck physical (table 8 0 0) (dir 8 0 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 8 0 0 n=true ∧ ∀ j,tangent 8 0 0 j n=true := by
    fin_cases n
    · exact v8_0_0_0
    · exact v8_0_0_1
    · exact v8_0_0_2
    · exact v8_0_0_3
    · exact v8_0_0_4
    · exact v8_0_0_5
    · exact v8_0_0_6
    · exact v8_0_0_7
    · exact v8_0_0_8
    · exact v8_0_0_9
    · exact v8_0_0_10
  exact variation_sound vs8_0_0 ds8_0_0 vi8_0_0 di8_0_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center8_0_0
#print axioms variation8_0_0
end HopfSpec.Round2mArc
