import TailArc670RowS14B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c14_1_6 : cc 14 1 6=true := by decide +kernel
theorem c14_1_7 : cc 14 1 7=true := by decide +kernel
theorem c14_1_8 : cc 14 1 8=true := by decide +kernel
theorem c14_1_9 : cc 14 1 9=true := by decide +kernel
theorem c14_1_10 : cc 14 1 10=true := by decide +kernel
theorem c14_1_11 : cc 14 1 11=true := by decide +kernel
theorem c14_1_12 : cc 14 1 12=true := by decide +kernel
theorem c14_1_13 : cc 14 1 13=true := by decide +kernel
theorem center14_1 : Round2hTaylor.check physical (cTable 14 1) (1/64) 16 64 14 = true := by
  apply center_sound cs14_1 ci14_1
  intro n; fin_cases n
  · exact c14_1_0
  · exact c14_1_1
  · exact c14_1_2
  · exact c14_1_3
  · exact c14_1_4
  · exact c14_1_5
  · exact c14_1_6
  · exact c14_1_7
  · exact c14_1_8
  · exact c14_1_9
  · exact c14_1_10
  · exact c14_1_11
  · exact c14_1_12
  · exact c14_1_13
#print axioms center14_1
end HopfSpec.TailArc670
