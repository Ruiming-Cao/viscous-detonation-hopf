import TailArc670RowS15B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c15_0_6 : cc 15 0 6=true := by decide +kernel
theorem c15_0_7 : cc 15 0 7=true := by decide +kernel
theorem c15_0_8 : cc 15 0 8=true := by decide +kernel
theorem c15_0_9 : cc 15 0 9=true := by decide +kernel
theorem c15_0_10 : cc 15 0 10=true := by decide +kernel
theorem c15_0_11 : cc 15 0 11=true := by decide +kernel
theorem c15_0_12 : cc 15 0 12=true := by decide +kernel
theorem center15_0 : Round2hTaylor.check physical (cTable 15 0) (1/64) 16 64 13 = true := by
  apply center_sound cs15_0 ci15_0
  intro n; fin_cases n
  · exact c15_0_0
  · exact c15_0_1
  · exact c15_0_2
  · exact c15_0_3
  · exact c15_0_4
  · exact c15_0_5
  · exact c15_0_6
  · exact c15_0_7
  · exact c15_0_8
  · exact c15_0_9
  · exact c15_0_10
  · exact c15_0_11
  · exact c15_0_12
#print axioms center15_0
end HopfSpec.TailArc670
