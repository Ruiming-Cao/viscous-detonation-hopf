import TailArc670RowS2B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c2_0_6 : cc 2 0 6=true := by decide +kernel
theorem c2_0_7 : cc 2 0 7=true := by decide +kernel
theorem c2_0_8 : cc 2 0 8=true := by decide +kernel
theorem c2_0_9 : cc 2 0 9=true := by decide +kernel
theorem c2_0_10 : cc 2 0 10=true := by decide +kernel
theorem c2_0_11 : cc 2 0 11=true := by decide +kernel
theorem c2_0_12 : cc 2 0 12=true := by decide +kernel
theorem center2_0 : Round2hTaylor.check physical (cTable 2 0) (1/64) 16 64 13 = true := by
  apply center_sound cs2_0 ci2_0
  intro n; fin_cases n
  · exact c2_0_0
  · exact c2_0_1
  · exact c2_0_2
  · exact c2_0_3
  · exact c2_0_4
  · exact c2_0_5
  · exact c2_0_6
  · exact c2_0_7
  · exact c2_0_8
  · exact c2_0_9
  · exact c2_0_10
  · exact c2_0_11
  · exact c2_0_12
#print axioms center2_0
theorem v2_0_6 : vc 2 0 6=true ∧ ∀ j,tangent 2 0 j 6=true := by decide +kernel
theorem v2_0_7 : vc 2 0 7=true ∧ ∀ j,tangent 2 0 j 7=true := by decide +kernel
theorem v2_0_8 : vc 2 0 8=true ∧ ∀ j,tangent 2 0 j 8=true := by decide +kernel
theorem v2_0_9 : vc 2 0 9=true ∧ ∀ j,tangent 2 0 j 9=true := by decide +kernel
theorem v2_0_10 : vc 2 0 10=true ∧ ∀ j,tangent 2 0 j 10=true := by decide +kernel
theorem v2_0_11 : vc 2 0 11=true ∧ ∀ j,tangent 2 0 j 11=true := by decide +kernel
theorem v2_0_12 : vc 2 0 12=true ∧ ∀ j,tangent 2 0 j 12=true := by decide +kernel
theorem variation2_0 : dualCheck physical (table 2 0) (dir 2 0) (1/32) 16 64 13 = true := by
  have h (n : Fin 13) : vc 2 0 n=true ∧ ∀ j,tangent 2 0 j n=true := by
    fin_cases n
    · exact v2_0_0
    · exact v2_0_1
    · exact v2_0_2
    · exact v2_0_3
    · exact v2_0_4
    · exact v2_0_5
    · exact v2_0_6
    · exact v2_0_7
    · exact v2_0_8
    · exact v2_0_9
    · exact v2_0_10
    · exact v2_0_11
    · exact v2_0_12
  exact variation_sound vs2_0 ds2_0 vi2_0 di2_0 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation2_0
end HopfSpec.TailArc670
