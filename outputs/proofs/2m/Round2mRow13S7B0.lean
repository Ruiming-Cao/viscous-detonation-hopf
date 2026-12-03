import Round2mRow13S7B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c13_7_0_6 : cc 13 7 0 6=true := by decide +kernel
theorem v13_7_0_6 : vc 13 7 0 6=true ∧ ∀ j,tangent 13 7 0 j 6=true := by decide +kernel
theorem c13_7_0_7 : cc 13 7 0 7=true := by decide +kernel
theorem v13_7_0_7 : vc 13 7 0 7=true ∧ ∀ j,tangent 13 7 0 j 7=true := by decide +kernel
theorem c13_7_0_8 : cc 13 7 0 8=true := by decide +kernel
theorem v13_7_0_8 : vc 13 7 0 8=true ∧ ∀ j,tangent 13 7 0 j 8=true := by decide +kernel
theorem c13_7_0_9 : cc 13 7 0 9=true := by decide +kernel
theorem v13_7_0_9 : vc 13 7 0 9=true ∧ ∀ j,tangent 13 7 0 j 9=true := by decide +kernel
theorem c13_7_0_10 : cc 13 7 0 10=true := by decide +kernel
theorem v13_7_0_10 : vc 13 7 0 10=true ∧ ∀ j,tangent 13 7 0 j 10=true := by decide +kernel
theorem c13_7_0_11 : cc 13 7 0 11=true := by decide +kernel
theorem c13_7_0_12 : cc 13 7 0 12=true := by decide +kernel
theorem center13_7_0 : Round2hTaylor.check physical (cTable 13 7 0) (1/32) 16 64 13=true := by
  apply center_sound cs13_7_0 ci13_7_0
  intro n;fin_cases n
  · exact c13_7_0_0
  · exact c13_7_0_1
  · exact c13_7_0_2
  · exact c13_7_0_3
  · exact c13_7_0_4
  · exact c13_7_0_5
  · exact c13_7_0_6
  · exact c13_7_0_7
  · exact c13_7_0_8
  · exact c13_7_0_9
  · exact c13_7_0_10
  · exact c13_7_0_11
  · exact c13_7_0_12
theorem variation13_7_0 : dualCheck physical (table 13 7 0) (dir 13 7 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 13 7 0 n=true ∧ ∀ j,tangent 13 7 0 j n=true := by
    fin_cases n
    · exact v13_7_0_0
    · exact v13_7_0_1
    · exact v13_7_0_2
    · exact v13_7_0_3
    · exact v13_7_0_4
    · exact v13_7_0_5
    · exact v13_7_0_6
    · exact v13_7_0_7
    · exact v13_7_0_8
    · exact v13_7_0_9
    · exact v13_7_0_10
  exact variation_sound vs13_7_0 ds13_7_0 vi13_7_0 di13_7_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center13_7_0
#print axioms variation13_7_0
end HopfSpec.Round2mArc
