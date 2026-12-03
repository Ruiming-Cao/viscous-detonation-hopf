import TailArc670RowS11B1Start
namespace HopfSpec.TailArc670
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem c11_1_6 : cc 11 1 6=true := by decide +kernel
theorem c11_1_7 : cc 11 1 7=true := by decide +kernel
theorem c11_1_8 : cc 11 1 8=true := by decide +kernel
theorem c11_1_9 : cc 11 1 9=true := by decide +kernel
theorem c11_1_10 : cc 11 1 10=true := by decide +kernel
theorem c11_1_11 : cc 11 1 11=true := by decide +kernel
theorem c11_1_12 : cc 11 1 12=true := by decide +kernel
theorem c11_1_13 : cc 11 1 13=true := by decide +kernel
theorem center11_1 : Round2hTaylor.check physical (cTable 11 1) (1/64) 16 64 14 = true := by
  apply center_sound cs11_1 ci11_1
  intro n; fin_cases n
  · exact c11_1_0
  · exact c11_1_1
  · exact c11_1_2
  · exact c11_1_3
  · exact c11_1_4
  · exact c11_1_5
  · exact c11_1_6
  · exact c11_1_7
  · exact c11_1_8
  · exact c11_1_9
  · exact c11_1_10
  · exact c11_1_11
  · exact c11_1_12
  · exact c11_1_13
#print axioms center11_1
end HopfSpec.TailArc670
