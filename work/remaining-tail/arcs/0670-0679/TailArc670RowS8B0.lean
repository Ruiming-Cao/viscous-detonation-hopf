import TailArc670RowS8B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c8_0_6 : cc 8 0 6=true := by decide +kernel
theorem c8_0_7 : cc 8 0 7=true := by decide +kernel
theorem c8_0_8 : cc 8 0 8=true := by decide +kernel
theorem c8_0_9 : cc 8 0 9=true := by decide +kernel
theorem c8_0_10 : cc 8 0 10=true := by decide +kernel
theorem c8_0_11 : cc 8 0 11=true := by decide +kernel
theorem c8_0_12 : cc 8 0 12=true := by decide +kernel
theorem center8_0 : Round2hTaylor.check physical (cTable 8 0) (1/64) 16 64 13 = true := by
  apply center_sound cs8_0 ci8_0
  intro n; fin_cases n
  · exact c8_0_0
  · exact c8_0_1
  · exact c8_0_2
  · exact c8_0_3
  · exact c8_0_4
  · exact c8_0_5
  · exact c8_0_6
  · exact c8_0_7
  · exact c8_0_8
  · exact c8_0_9
  · exact c8_0_10
  · exact c8_0_11
  · exact c8_0_12
#print axioms center8_0
end HopfSpec.TailArc670
