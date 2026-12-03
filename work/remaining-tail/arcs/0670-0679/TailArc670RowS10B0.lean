import TailArc670RowS10B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c10_0_6 : cc 10 0 6=true := by decide +kernel
theorem c10_0_7 : cc 10 0 7=true := by decide +kernel
theorem c10_0_8 : cc 10 0 8=true := by decide +kernel
theorem c10_0_9 : cc 10 0 9=true := by decide +kernel
theorem c10_0_10 : cc 10 0 10=true := by decide +kernel
theorem c10_0_11 : cc 10 0 11=true := by decide +kernel
theorem c10_0_12 : cc 10 0 12=true := by decide +kernel
theorem center10_0 : Round2hTaylor.check physical (cTable 10 0) (1/64) 16 64 13 = true := by
  apply center_sound cs10_0 ci10_0
  intro n; fin_cases n
  · exact c10_0_0
  · exact c10_0_1
  · exact c10_0_2
  · exact c10_0_3
  · exact c10_0_4
  · exact c10_0_5
  · exact c10_0_6
  · exact c10_0_7
  · exact c10_0_8
  · exact c10_0_9
  · exact c10_0_10
  · exact c10_0_11
  · exact c10_0_12
#print axioms center10_0
end HopfSpec.TailArc670
