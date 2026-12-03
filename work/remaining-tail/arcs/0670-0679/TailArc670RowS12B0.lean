import TailArc670RowS12B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c12_0_6 : cc 12 0 6=true := by decide +kernel
theorem c12_0_7 : cc 12 0 7=true := by decide +kernel
theorem c12_0_8 : cc 12 0 8=true := by decide +kernel
theorem c12_0_9 : cc 12 0 9=true := by decide +kernel
theorem c12_0_10 : cc 12 0 10=true := by decide +kernel
theorem c12_0_11 : cc 12 0 11=true := by decide +kernel
theorem c12_0_12 : cc 12 0 12=true := by decide +kernel
theorem center12_0 : Round2hTaylor.check physical (cTable 12 0) (1/64) 16 64 13 = true := by
  apply center_sound cs12_0 ci12_0
  intro n; fin_cases n
  · exact c12_0_0
  · exact c12_0_1
  · exact c12_0_2
  · exact c12_0_3
  · exact c12_0_4
  · exact c12_0_5
  · exact c12_0_6
  · exact c12_0_7
  · exact c12_0_8
  · exact c12_0_9
  · exact c12_0_10
  · exact c12_0_11
  · exact c12_0_12
#print axioms center12_0
end HopfSpec.TailArc670
