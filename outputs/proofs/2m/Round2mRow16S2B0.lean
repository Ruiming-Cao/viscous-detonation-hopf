import Round2mRow16S2B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c16_2_0_6 : cc 16 2 0 6=true := by decide +kernel
theorem v16_2_0_6 : vc 16 2 0 6=true ∧ ∀ j,tangent 16 2 0 j 6=true := by decide +kernel
theorem c16_2_0_7 : cc 16 2 0 7=true := by decide +kernel
theorem v16_2_0_7 : vc 16 2 0 7=true ∧ ∀ j,tangent 16 2 0 j 7=true := by decide +kernel
theorem c16_2_0_8 : cc 16 2 0 8=true := by decide +kernel
theorem v16_2_0_8 : vc 16 2 0 8=true ∧ ∀ j,tangent 16 2 0 j 8=true := by decide +kernel
theorem c16_2_0_9 : cc 16 2 0 9=true := by decide +kernel
theorem v16_2_0_9 : vc 16 2 0 9=true ∧ ∀ j,tangent 16 2 0 j 9=true := by decide +kernel
theorem c16_2_0_10 : cc 16 2 0 10=true := by decide +kernel
theorem v16_2_0_10 : vc 16 2 0 10=true ∧ ∀ j,tangent 16 2 0 j 10=true := by decide +kernel
theorem c16_2_0_11 : cc 16 2 0 11=true := by decide +kernel
theorem c16_2_0_12 : cc 16 2 0 12=true := by decide +kernel
theorem center16_2_0 : Round2hTaylor.check physical (cTable 16 2 0) (1/32) 16 64 13=true := by
  apply center_sound cs16_2_0 ci16_2_0
  intro n;fin_cases n
  · exact c16_2_0_0
  · exact c16_2_0_1
  · exact c16_2_0_2
  · exact c16_2_0_3
  · exact c16_2_0_4
  · exact c16_2_0_5
  · exact c16_2_0_6
  · exact c16_2_0_7
  · exact c16_2_0_8
  · exact c16_2_0_9
  · exact c16_2_0_10
  · exact c16_2_0_11
  · exact c16_2_0_12
theorem variation16_2_0 : dualCheck physical (table 16 2 0) (dir 16 2 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 16 2 0 n=true ∧ ∀ j,tangent 16 2 0 j n=true := by
    fin_cases n
    · exact v16_2_0_0
    · exact v16_2_0_1
    · exact v16_2_0_2
    · exact v16_2_0_3
    · exact v16_2_0_4
    · exact v16_2_0_5
    · exact v16_2_0_6
    · exact v16_2_0_7
    · exact v16_2_0_8
    · exact v16_2_0_9
    · exact v16_2_0_10
  exact variation_sound vs16_2_0 ds16_2_0 vi16_2_0 di16_2_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center16_2_0
#print axioms variation16_2_0
end HopfSpec.Round2mArc
