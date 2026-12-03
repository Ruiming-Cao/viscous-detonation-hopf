import TailArc670RowS14B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c14_0_6 : cc 14 0 6=true := by decide +kernel
theorem c14_0_7 : cc 14 0 7=true := by decide +kernel
theorem c14_0_8 : cc 14 0 8=true := by decide +kernel
theorem c14_0_9 : cc 14 0 9=true := by decide +kernel
theorem c14_0_10 : cc 14 0 10=true := by decide +kernel
theorem c14_0_11 : cc 14 0 11=true := by decide +kernel
theorem c14_0_12 : cc 14 0 12=true := by decide +kernel
theorem center14_0 : Round2hTaylor.check physical (cTable 14 0) (1/64) 16 64 13 = true := by
  apply center_sound cs14_0 ci14_0
  intro n; fin_cases n
  · exact c14_0_0
  · exact c14_0_1
  · exact c14_0_2
  · exact c14_0_3
  · exact c14_0_4
  · exact c14_0_5
  · exact c14_0_6
  · exact c14_0_7
  · exact c14_0_8
  · exact c14_0_9
  · exact c14_0_10
  · exact c14_0_11
  · exact c14_0_12
#print axioms center14_0
end HopfSpec.TailArc670
