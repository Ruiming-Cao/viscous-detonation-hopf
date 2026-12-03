import TailArc670RowS12B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c12_1_6 : cc 12 1 6=true := by decide +kernel
theorem c12_1_7 : cc 12 1 7=true := by decide +kernel
theorem c12_1_8 : cc 12 1 8=true := by decide +kernel
theorem c12_1_9 : cc 12 1 9=true := by decide +kernel
theorem c12_1_10 : cc 12 1 10=true := by decide +kernel
theorem c12_1_11 : cc 12 1 11=true := by decide +kernel
theorem c12_1_12 : cc 12 1 12=true := by decide +kernel
theorem c12_1_13 : cc 12 1 13=true := by decide +kernel
theorem center12_1 : Round2hTaylor.check physical (cTable 12 1) (1/64) 16 64 14 = true := by
  apply center_sound cs12_1 ci12_1
  intro n; fin_cases n
  · exact c12_1_0
  · exact c12_1_1
  · exact c12_1_2
  · exact c12_1_3
  · exact c12_1_4
  · exact c12_1_5
  · exact c12_1_6
  · exact c12_1_7
  · exact c12_1_8
  · exact c12_1_9
  · exact c12_1_10
  · exact c12_1_11
  · exact c12_1_12
  · exact c12_1_13
#print axioms center12_1
end HopfSpec.TailArc670
