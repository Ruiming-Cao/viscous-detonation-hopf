import TailArc670RowS2B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c2_1_6 : cc 2 1 6=true := by decide +kernel
theorem c2_1_7 : cc 2 1 7=true := by decide +kernel
theorem c2_1_8 : cc 2 1 8=true := by decide +kernel
theorem c2_1_9 : cc 2 1 9=true := by decide +kernel
theorem c2_1_10 : cc 2 1 10=true := by decide +kernel
theorem c2_1_11 : cc 2 1 11=true := by decide +kernel
theorem c2_1_12 : cc 2 1 12=true := by decide +kernel
theorem c2_1_13 : cc 2 1 13=true := by decide +kernel
theorem center2_1 : Round2hTaylor.check physical (cTable 2 1) (1/64) 16 64 14 = true := by
  apply center_sound cs2_1 ci2_1
  intro n; fin_cases n
  · exact c2_1_0
  · exact c2_1_1
  · exact c2_1_2
  · exact c2_1_3
  · exact c2_1_4
  · exact c2_1_5
  · exact c2_1_6
  · exact c2_1_7
  · exact c2_1_8
  · exact c2_1_9
  · exact c2_1_10
  · exact c2_1_11
  · exact c2_1_12
  · exact c2_1_13
#print axioms center2_1
theorem v2_1_6 : vc 2 1 6=true ∧ ∀ j,tangent 2 1 j 6=true := by decide +kernel
theorem v2_1_7 : vc 2 1 7=true ∧ ∀ j,tangent 2 1 j 7=true := by decide +kernel
theorem v2_1_8 : vc 2 1 8=true ∧ ∀ j,tangent 2 1 j 8=true := by decide +kernel
theorem v2_1_9 : vc 2 1 9=true ∧ ∀ j,tangent 2 1 j 9=true := by decide +kernel
theorem v2_1_10 : vc 2 1 10=true ∧ ∀ j,tangent 2 1 j 10=true := by decide +kernel
theorem v2_1_11 : vc 2 1 11=true ∧ ∀ j,tangent 2 1 j 11=true := by decide +kernel
theorem v2_1_12 : vc 2 1 12=true ∧ ∀ j,tangent 2 1 j 12=true := by decide +kernel
theorem v2_1_13 : vc 2 1 13=true ∧ ∀ j,tangent 2 1 j 13=true := by decide +kernel
theorem variation2_1 : dualCheck physical (table 2 1) (dir 2 1) (1/32) 16 64 14 = true := by
  have h (n : Fin 14) : vc 2 1 n=true ∧ ∀ j,tangent 2 1 j n=true := by
    fin_cases n
    · exact v2_1_0
    · exact v2_1_1
    · exact v2_1_2
    · exact v2_1_3
    · exact v2_1_4
    · exact v2_1_5
    · exact v2_1_6
    · exact v2_1_7
    · exact v2_1_8
    · exact v2_1_9
    · exact v2_1_10
    · exact v2_1_11
    · exact v2_1_12
    · exact v2_1_13
  exact variation_sound vs2_1 ds2_1 vi2_1 di2_1 (fun n=>(h n).1) (fun n=>(h n).2)
#print axioms variation2_1
end HopfSpec.TailArc670
