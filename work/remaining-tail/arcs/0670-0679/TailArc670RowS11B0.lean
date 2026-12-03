import TailArc670RowS11B0Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c11_0_6 : cc 11 0 6=true := by decide +kernel
theorem c11_0_7 : cc 11 0 7=true := by decide +kernel
theorem c11_0_8 : cc 11 0 8=true := by decide +kernel
theorem c11_0_9 : cc 11 0 9=true := by decide +kernel
theorem c11_0_10 : cc 11 0 10=true := by decide +kernel
theorem c11_0_11 : cc 11 0 11=true := by decide +kernel
theorem c11_0_12 : cc 11 0 12=true := by decide +kernel
theorem center11_0 : Round2hTaylor.check physical (cTable 11 0) (1/64) 16 64 13 = true := by
  apply center_sound cs11_0 ci11_0
  intro n; fin_cases n
  · exact c11_0_0
  · exact c11_0_1
  · exact c11_0_2
  · exact c11_0_3
  · exact c11_0_4
  · exact c11_0_5
  · exact c11_0_6
  · exact c11_0_7
  · exact c11_0_8
  · exact c11_0_9
  · exact c11_0_10
  · exact c11_0_11
  · exact c11_0_12
#print axioms center11_0
end HopfSpec.TailArc670
