import Round2mRow17S4B0Start
namespace HopfSpec.Round2mArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem c17_4_0_6 : cc 17 4 0 6=true := by decide +kernel
theorem v17_4_0_6 : vc 17 4 0 6=true ∧ ∀ j,tangent 17 4 0 j 6=true := by decide +kernel
theorem c17_4_0_7 : cc 17 4 0 7=true := by decide +kernel
theorem v17_4_0_7 : vc 17 4 0 7=true ∧ ∀ j,tangent 17 4 0 j 7=true := by decide +kernel
theorem c17_4_0_8 : cc 17 4 0 8=true := by decide +kernel
theorem v17_4_0_8 : vc 17 4 0 8=true ∧ ∀ j,tangent 17 4 0 j 8=true := by decide +kernel
theorem c17_4_0_9 : cc 17 4 0 9=true := by decide +kernel
theorem v17_4_0_9 : vc 17 4 0 9=true ∧ ∀ j,tangent 17 4 0 j 9=true := by decide +kernel
theorem c17_4_0_10 : cc 17 4 0 10=true := by decide +kernel
theorem v17_4_0_10 : vc 17 4 0 10=true ∧ ∀ j,tangent 17 4 0 j 10=true := by decide +kernel
theorem c17_4_0_11 : cc 17 4 0 11=true := by decide +kernel
theorem c17_4_0_12 : cc 17 4 0 12=true := by decide +kernel
theorem center17_4_0 : Round2hTaylor.check physical (cTable 17 4 0) (1/32) 16 64 13=true := by
  apply center_sound cs17_4_0 ci17_4_0
  intro n;fin_cases n
  · exact c17_4_0_0
  · exact c17_4_0_1
  · exact c17_4_0_2
  · exact c17_4_0_3
  · exact c17_4_0_4
  · exact c17_4_0_5
  · exact c17_4_0_6
  · exact c17_4_0_7
  · exact c17_4_0_8
  · exact c17_4_0_9
  · exact c17_4_0_10
  · exact c17_4_0_11
  · exact c17_4_0_12
theorem variation17_4_0 : dualCheck physical (table 17 4 0) (dir 17 4 0) (1/32) 16 64 11=true := by
  have h (n : Fin 11) : vc 17 4 0 n=true ∧ ∀ j,tangent 17 4 0 j n=true := by
    fin_cases n
    · exact v17_4_0_0
    · exact v17_4_0_1
    · exact v17_4_0_2
    · exact v17_4_0_3
    · exact v17_4_0_4
    · exact v17_4_0_5
    · exact v17_4_0_6
    · exact v17_4_0_7
    · exact v17_4_0_8
    · exact v17_4_0_9
    · exact v17_4_0_10
  exact variation_sound vs17_4_0 ds17_4_0 vi17_4_0 di17_4_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms center17_4_0
#print axioms variation17_4_0
end HopfSpec.Round2mArc
