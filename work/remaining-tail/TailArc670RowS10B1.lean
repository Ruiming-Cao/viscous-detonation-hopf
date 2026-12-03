import TailArc670RowS10B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c10_1_6 : cc 10 1 6=true := by decide +kernel
theorem c10_1_7 : cc 10 1 7=true := by decide +kernel
theorem c10_1_8 : cc 10 1 8=true := by decide +kernel
theorem c10_1_9 : cc 10 1 9=true := by decide +kernel
theorem c10_1_10 : cc 10 1 10=true := by decide +kernel
theorem c10_1_11 : cc 10 1 11=true := by decide +kernel
theorem c10_1_12 : cc 10 1 12=true := by decide +kernel
theorem c10_1_13 : cc 10 1 13=true := by decide +kernel
theorem center10_1 : Round2hTaylor.check physical (cTable 10 1) (1/64) 16 64 14 = true := by
  apply center_sound cs10_1 ci10_1
  intro n; fin_cases n
  · exact c10_1_0
  · exact c10_1_1
  · exact c10_1_2
  · exact c10_1_3
  · exact c10_1_4
  · exact c10_1_5
  · exact c10_1_6
  · exact c10_1_7
  · exact c10_1_8
  · exact c10_1_9
  · exact c10_1_10
  · exact c10_1_11
  · exact c10_1_12
  · exact c10_1_13
#print axioms center10_1
end HopfSpec.TailArc670
