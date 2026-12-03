import Round2kRow0S3B0Start
namespace HopfSpec.Round2kArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c0_3_0_6 : cc 0 3 0 6=true := by decide +kernel
theorem v0_3_0_6 : vc 0 3 0 6=true ∧ ∀ j,tangent 0 3 0 j 6=true := by decide +kernel
theorem c0_3_0_7 : cc 0 3 0 7=true := by decide +kernel
theorem v0_3_0_7 : vc 0 3 0 7=true ∧ ∀ j,tangent 0 3 0 j 7=true := by decide +kernel
theorem c0_3_0_8 : cc 0 3 0 8=true := by decide +kernel
theorem v0_3_0_8 : vc 0 3 0 8=true ∧ ∀ j,tangent 0 3 0 j 8=true := by decide +kernel
theorem c0_3_0_9 : cc 0 3 0 9=true := by decide +kernel
theorem v0_3_0_9 : vc 0 3 0 9=true ∧ ∀ j,tangent 0 3 0 j 9=true := by decide +kernel
theorem c0_3_0_10 : cc 0 3 0 10=true := by decide +kernel
theorem v0_3_0_10 : vc 0 3 0 10=true ∧ ∀ j,tangent 0 3 0 j 10=true := by decide +kernel
theorem c0_3_0_11 : cc 0 3 0 11=true := by decide +kernel
theorem c0_3_0_12 : cc 0 3 0 12=true := by decide +kernel
theorem c0_3_0_13 : cc 0 3 0 13=true := by decide +kernel
theorem c0_3_0_14 : cc 0 3 0 14=true := by decide +kernel
theorem center0_3_0 : Round2hTaylor.check physical (cTable 0 3 0) (1/32) 16 64 15=true := by
  apply center_sound cs0_3_0 ci0_3_0
  intro n;fin_cases n
  · exact c0_3_0_0
  · exact c0_3_0_1
  · exact c0_3_0_2
  · exact c0_3_0_3
  · exact c0_3_0_4
  · exact c0_3_0_5
  · exact c0_3_0_6
  · exact c0_3_0_7
  · exact c0_3_0_8
  · exact c0_3_0_9
  · exact c0_3_0_10
  · exact c0_3_0_11
  · exact c0_3_0_12
  · exact c0_3_0_13
  · exact c0_3_0_14
theorem variation0_3_0 : dualCheck physical (table 0 3 0) (dir 0 3 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 0 3 0 n=true ∧ ∀ j,tangent 0 3 0 j n=true := by
    fin_cases n
    · exact v0_3_0_0
    · exact v0_3_0_1
    · exact v0_3_0_2
    · exact v0_3_0_3
    · exact v0_3_0_4
    · exact v0_3_0_5
    · exact v0_3_0_6
    · exact v0_3_0_7
    · exact v0_3_0_8
    · exact v0_3_0_9
    · exact v0_3_0_10
  exact variation_sound vs0_3_0 ds0_3_0 vi0_3_0 di0_3_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center0_3_0
#print axioms variation0_3_0
end HopfSpec.Round2kArc
