import TailArc670RowS13B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c13_0_6 : cc 13 0 6=true := by decide +kernel
theorem c13_0_7 : cc 13 0 7=true := by decide +kernel
theorem c13_0_8 : cc 13 0 8=true := by decide +kernel
theorem c13_0_9 : cc 13 0 9=true := by decide +kernel
theorem c13_0_10 : cc 13 0 10=true := by decide +kernel
theorem c13_0_11 : cc 13 0 11=true := by decide +kernel
theorem c13_0_12 : cc 13 0 12=true := by decide +kernel
theorem center13_0 : Round2hTaylor.check physical (cTable 13 0) (1/64) 16 64 13 = true := by
  apply center_sound cs13_0 ci13_0
  intro n; fin_cases n
  · exact c13_0_0
  · exact c13_0_1
  · exact c13_0_2
  · exact c13_0_3
  · exact c13_0_4
  · exact c13_0_5
  · exact c13_0_6
  · exact c13_0_7
  · exact c13_0_8
  · exact c13_0_9
  · exact c13_0_10
  · exact c13_0_11
  · exact c13_0_12
#print axioms center13_0
end HopfSpec.TailArc670
