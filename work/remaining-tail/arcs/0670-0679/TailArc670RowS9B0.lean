import TailArc670RowS9B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c9_0_6 : cc 9 0 6=true := by decide +kernel
theorem c9_0_7 : cc 9 0 7=true := by decide +kernel
theorem c9_0_8 : cc 9 0 8=true := by decide +kernel
theorem c9_0_9 : cc 9 0 9=true := by decide +kernel
theorem c9_0_10 : cc 9 0 10=true := by decide +kernel
theorem c9_0_11 : cc 9 0 11=true := by decide +kernel
theorem c9_0_12 : cc 9 0 12=true := by decide +kernel
theorem center9_0 : Round2hTaylor.check physical (cTable 9 0) (1/64) 16 64 13 = true := by
  apply center_sound cs9_0 ci9_0
  intro n; fin_cases n
  · exact c9_0_0
  · exact c9_0_1
  · exact c9_0_2
  · exact c9_0_3
  · exact c9_0_4
  · exact c9_0_5
  · exact c9_0_6
  · exact c9_0_7
  · exact c9_0_8
  · exact c9_0_9
  · exact c9_0_10
  · exact c9_0_11
  · exact c9_0_12
#print axioms center9_0
end HopfSpec.TailArc670
