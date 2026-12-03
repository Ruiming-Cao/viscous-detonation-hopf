import TailArc670RowS13B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c13_1_6 : cc 13 1 6=true := by decide +kernel
theorem c13_1_7 : cc 13 1 7=true := by decide +kernel
theorem c13_1_8 : cc 13 1 8=true := by decide +kernel
theorem c13_1_9 : cc 13 1 9=true := by decide +kernel
theorem c13_1_10 : cc 13 1 10=true := by decide +kernel
theorem c13_1_11 : cc 13 1 11=true := by decide +kernel
theorem c13_1_12 : cc 13 1 12=true := by decide +kernel
theorem c13_1_13 : cc 13 1 13=true := by decide +kernel
theorem center13_1 : Round2hTaylor.check physical (cTable 13 1) (1/64) 16 64 14 = true := by
  apply center_sound cs13_1 ci13_1
  intro n; fin_cases n
  · exact c13_1_0
  · exact c13_1_1
  · exact c13_1_2
  · exact c13_1_3
  · exact c13_1_4
  · exact c13_1_5
  · exact c13_1_6
  · exact c13_1_7
  · exact c13_1_8
  · exact c13_1_9
  · exact c13_1_10
  · exact c13_1_11
  · exact c13_1_12
  · exact c13_1_13
#print axioms center13_1
end HopfSpec.TailArc670
