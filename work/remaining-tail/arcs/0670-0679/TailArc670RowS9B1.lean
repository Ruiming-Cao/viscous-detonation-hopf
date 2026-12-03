import TailArc670RowS9B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c9_1_6 : cc 9 1 6=true := by decide +kernel
theorem c9_1_7 : cc 9 1 7=true := by decide +kernel
theorem c9_1_8 : cc 9 1 8=true := by decide +kernel
theorem c9_1_9 : cc 9 1 9=true := by decide +kernel
theorem c9_1_10 : cc 9 1 10=true := by decide +kernel
theorem c9_1_11 : cc 9 1 11=true := by decide +kernel
theorem c9_1_12 : cc 9 1 12=true := by decide +kernel
theorem c9_1_13 : cc 9 1 13=true := by decide +kernel
theorem center9_1 : Round2hTaylor.check physical (cTable 9 1) (1/64) 16 64 14 = true := by
  apply center_sound cs9_1 ci9_1
  intro n; fin_cases n
  · exact c9_1_0
  · exact c9_1_1
  · exact c9_1_2
  · exact c9_1_3
  · exact c9_1_4
  · exact c9_1_5
  · exact c9_1_6
  · exact c9_1_7
  · exact c9_1_8
  · exact c9_1_9
  · exact c9_1_10
  · exact c9_1_11
  · exact c9_1_12
  · exact c9_1_13
#print axioms center9_1
end HopfSpec.TailArc670
