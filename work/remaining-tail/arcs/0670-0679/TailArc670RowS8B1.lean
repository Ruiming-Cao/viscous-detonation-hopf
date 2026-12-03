import TailArc670RowS8B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c8_1_6 : cc 8 1 6=true := by decide +kernel
theorem c8_1_7 : cc 8 1 7=true := by decide +kernel
theorem c8_1_8 : cc 8 1 8=true := by decide +kernel
theorem c8_1_9 : cc 8 1 9=true := by decide +kernel
theorem c8_1_10 : cc 8 1 10=true := by decide +kernel
theorem c8_1_11 : cc 8 1 11=true := by decide +kernel
theorem c8_1_12 : cc 8 1 12=true := by decide +kernel
theorem c8_1_13 : cc 8 1 13=true := by decide +kernel
theorem center8_1 : Round2hTaylor.check physical (cTable 8 1) (1/64) 16 64 14 = true := by
  apply center_sound cs8_1 ci8_1
  intro n; fin_cases n
  · exact c8_1_0
  · exact c8_1_1
  · exact c8_1_2
  · exact c8_1_3
  · exact c8_1_4
  · exact c8_1_5
  · exact c8_1_6
  · exact c8_1_7
  · exact c8_1_8
  · exact c8_1_9
  · exact c8_1_10
  · exact c8_1_11
  · exact c8_1_12
  · exact c8_1_13
#print axioms center8_1
end HopfSpec.TailArc670
