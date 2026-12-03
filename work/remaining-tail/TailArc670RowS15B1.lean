import TailArc670RowS15B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c15_1_6 : cc 15 1 6=true := by decide +kernel
theorem c15_1_7 : cc 15 1 7=true := by decide +kernel
theorem c15_1_8 : cc 15 1 8=true := by decide +kernel
theorem c15_1_9 : cc 15 1 9=true := by decide +kernel
theorem c15_1_10 : cc 15 1 10=true := by decide +kernel
theorem c15_1_11 : cc 15 1 11=true := by decide +kernel
theorem c15_1_12 : cc 15 1 12=true := by decide +kernel
theorem c15_1_13 : cc 15 1 13=true := by decide +kernel
theorem center15_1 : Round2hTaylor.check physical (cTable 15 1) (1/64) 16 64 14 = true := by
  apply center_sound cs15_1 ci15_1
  intro n; fin_cases n
  · exact c15_1_0
  · exact c15_1_1
  · exact c15_1_2
  · exact c15_1_3
  · exact c15_1_4
  · exact c15_1_5
  · exact c15_1_6
  · exact c15_1_7
  · exact c15_1_8
  · exact c15_1_9
  · exact c15_1_10
  · exact c15_1_11
  · exact c15_1_12
  · exact c15_1_13
#print axioms center15_1
end HopfSpec.TailArc670
