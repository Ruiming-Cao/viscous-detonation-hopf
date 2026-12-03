import Round2kRow0S0B0
import Round2kRow0S0B1
import Round2kRow0S1B0
import Round2kRow0S1B1
import Round2kRow0S2B0
import Round2kRow0S2B1
import Round2kRow0S3B0
import Round2kRow0S3B1
import Round2kRow0S4B0
import Round2kRow0S4B1
import Round2kRow0S5B0
import Round2kRow0S5B1
import Round2kRow0S6B0
import Round2kRow0S6B1
import Round2kRow0S7B0
import Round2kRow0S7B1
import Round2kRow1S0B0
import Round2kRow1S0B1
import Round2kRow1S1B0
import Round2kRow1S1B1
import Round2kRow1S2B0
import Round2kRow1S2B1
import Round2kRow1S3B0
import Round2kRow1S3B1
import Round2kRow1S4B0
import Round2kRow1S4B1
import Round2kRow1S5B0
import Round2kRow1S5B1
import Round2kRow1S6B0
import Round2kRow1S6B1
import Round2kRow1S7B0
import Round2kRow1S7B1
import Round2kRow2S0B0
import Round2kRow2S0B1
import Round2kRow2S1B0
import Round2kRow2S1B1
import Round2kRow2S2B0
import Round2kRow2S2B1
import Round2kRow2S3B0
import Round2kRow2S3B1
import Round2kRow2S4B0
import Round2kRow2S4B1
import Round2kRow2S5B0
import Round2kRow2S5B1
import Round2kRow2S6B0
import Round2kRow2S6B1
import Round2kRow2S7B0
import Round2kRow2S7B1
import Round2kRow3S0B0
import Round2kRow3S0B1
import Round2kRow3S1B0
import Round2kRow3S1B1
import Round2kRow3S2B0
import Round2kRow3S2B1
import Round2kRow3S3B0
import Round2kRow3S3B1
import Round2kRow3S4B0
import Round2kRow3S4B1
import Round2kRow3S5B0
import Round2kRow3S5B1
import Round2kRow3S6B0
import Round2kRow3S6B1
import Round2kRow3S7B0
import Round2kRow3S7B1
import Round2kRow4S0B0
import Round2kRow4S0B1
import Round2kRow4S1B0
import Round2kRow4S1B1
import Round2kRow4S2B0
import Round2kRow4S2B1
import Round2kRow4S3B0
import Round2kRow4S3B1
import Round2kRow4S4B0
import Round2kRow4S4B1
import Round2kRow4S5B0
import Round2kRow4S5B1
import Round2kRow4S6B0
import Round2kRow4S6B1
import Round2kRow4S7B0
import Round2kRow4S7B1
import Round2kRow5S0B0
import Round2kRow5S0B1
import Round2kRow5S1B0
import Round2kRow5S1B1
import Round2kRow5S2B0
import Round2kRow5S2B1
import Round2kRow5S3B0
import Round2kRow5S3B1
import Round2kRow5S4B0
import Round2kRow5S4B1
import Round2kRow5S5B0
import Round2kRow5S5B1
import Round2kRow5S6B0
import Round2kRow5S6B1
import Round2kRow5S7B0
import Round2kRow5S7B1
import Round2kRow6S0B0
import Round2kRow6S0B1
import Round2kRow6S1B0
import Round2kRow6S1B1
import Round2kRow6S2B0
import Round2kRow6S2B1
import Round2kRow6S3B0
import Round2kRow6S3B1
import Round2kRow6S4B0
import Round2kRow6S4B1
import Round2kRow6S5B0
import Round2kRow6S5B1
import Round2kRow6S6B0
import Round2kRow6S6B1
import Round2kRow6S7B0
import Round2kRow6S7B1
namespace HopfSpec.Round2kArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem center_point (i : Fin 7) (s : Fin 8) : Round2hTaylor.check physical (cTable i s 0) (1/32) 16 64 (cOrder i-1)=true := by
  fin_cases i <;> fin_cases s
  · exact center0_0_0
  · exact center0_1_0
  · exact center0_2_0
  · exact center0_3_0
  · exact center0_4_0
  · exact center0_5_0
  · exact center0_6_0
  · exact center0_7_0
  · exact center1_0_0
  · exact center1_1_0
  · exact center1_2_0
  · exact center1_3_0
  · exact center1_4_0
  · exact center1_5_0
  · exact center1_6_0
  · exact center1_7_0
  · exact center2_0_0
  · exact center2_1_0
  · exact center2_2_0
  · exact center2_3_0
  · exact center2_4_0
  · exact center2_5_0
  · exact center2_6_0
  · exact center2_7_0
  · exact center3_0_0
  · exact center3_1_0
  · exact center3_2_0
  · exact center3_3_0
  · exact center3_4_0
  · exact center3_5_0
  · exact center3_6_0
  · exact center3_7_0
  · exact center4_0_0
  · exact center4_1_0
  · exact center4_2_0
  · exact center4_3_0
  · exact center4_4_0
  · exact center4_5_0
  · exact center4_6_0
  · exact center4_7_0
  · exact center5_0_0
  · exact center5_1_0
  · exact center5_2_0
  · exact center5_3_0
  · exact center5_4_0
  · exact center5_5_0
  · exact center5_6_0
  · exact center5_7_0
  · exact center6_0_0
  · exact center6_1_0
  · exact center6_2_0
  · exact center6_3_0
  · exact center6_4_0
  · exact center6_5_0
  · exact center6_6_0
  · exact center6_7_0
#print axioms center_point
theorem center_tube (i : Fin 7) (s : Fin 8) : Round2hTaylor.check physical (cTable i s 1) (1/32) 16 64 (cOrder i)=true := by
  fin_cases i <;> fin_cases s
  · exact center0_0_1
  · exact center0_1_1
  · exact center0_2_1
  · exact center0_3_1
  · exact center0_4_1
  · exact center0_5_1
  · exact center0_6_1
  · exact center0_7_1
  · exact center1_0_1
  · exact center1_1_1
  · exact center1_2_1
  · exact center1_3_1
  · exact center1_4_1
  · exact center1_5_1
  · exact center1_6_1
  · exact center1_7_1
  · exact center2_0_1
  · exact center2_1_1
  · exact center2_2_1
  · exact center2_3_1
  · exact center2_4_1
  · exact center2_5_1
  · exact center2_6_1
  · exact center2_7_1
  · exact center3_0_1
  · exact center3_1_1
  · exact center3_2_1
  · exact center3_3_1
  · exact center3_4_1
  · exact center3_5_1
  · exact center3_6_1
  · exact center3_7_1
  · exact center4_0_1
  · exact center4_1_1
  · exact center4_2_1
  · exact center4_3_1
  · exact center4_4_1
  · exact center4_5_1
  · exact center4_6_1
  · exact center4_7_1
  · exact center5_0_1
  · exact center5_1_1
  · exact center5_2_1
  · exact center5_3_1
  · exact center5_4_1
  · exact center5_5_1
  · exact center5_6_1
  · exact center5_7_1
  · exact center6_0_1
  · exact center6_1_1
  · exact center6_2_1
  · exact center6_3_1
  · exact center6_4_1
  · exact center6_5_1
  · exact center6_6_1
  · exact center6_7_1
#print axioms center_tube
theorem variation_point (i : Fin 7) (s : Fin 8) : dualCheck physical (table i s 0) (dir i s 0) (1/32) 16 64 11=true := by
  fin_cases i <;> fin_cases s
  · exact variation0_0_0
  · exact variation0_1_0
  · exact variation0_2_0
  · exact variation0_3_0
  · exact variation0_4_0
  · exact variation0_5_0
  · exact variation0_6_0
  · exact variation0_7_0
  · exact variation1_0_0
  · exact variation1_1_0
  · exact variation1_2_0
  · exact variation1_3_0
  · exact variation1_4_0
  · exact variation1_5_0
  · exact variation1_6_0
  · exact variation1_7_0
  · exact variation2_0_0
  · exact variation2_1_0
  · exact variation2_2_0
  · exact variation2_3_0
  · exact variation2_4_0
  · exact variation2_5_0
  · exact variation2_6_0
  · exact variation2_7_0
  · exact variation3_0_0
  · exact variation3_1_0
  · exact variation3_2_0
  · exact variation3_3_0
  · exact variation3_4_0
  · exact variation3_5_0
  · exact variation3_6_0
  · exact variation3_7_0
  · exact variation4_0_0
  · exact variation4_1_0
  · exact variation4_2_0
  · exact variation4_3_0
  · exact variation4_4_0
  · exact variation4_5_0
  · exact variation4_6_0
  · exact variation4_7_0
  · exact variation5_0_0
  · exact variation5_1_0
  · exact variation5_2_0
  · exact variation5_3_0
  · exact variation5_4_0
  · exact variation5_5_0
  · exact variation5_6_0
  · exact variation5_7_0
  · exact variation6_0_0
  · exact variation6_1_0
  · exact variation6_2_0
  · exact variation6_3_0
  · exact variation6_4_0
  · exact variation6_5_0
  · exact variation6_6_0
  · exact variation6_7_0
#print axioms variation_point
theorem variation_tube (i : Fin 7) (s : Fin 8) : dualCheck physical (table i s 1) (dir i s 1) (1/32) 16 64 12=true := by
  fin_cases i <;> fin_cases s
  · exact variation0_0_1
  · exact variation0_1_1
  · exact variation0_2_1
  · exact variation0_3_1
  · exact variation0_4_1
  · exact variation0_5_1
  · exact variation0_6_1
  · exact variation0_7_1
  · exact variation1_0_1
  · exact variation1_1_1
  · exact variation1_2_1
  · exact variation1_3_1
  · exact variation1_4_1
  · exact variation1_5_1
  · exact variation1_6_1
  · exact variation1_7_1
  · exact variation2_0_1
  · exact variation2_1_1
  · exact variation2_2_1
  · exact variation2_3_1
  · exact variation2_4_1
  · exact variation2_5_1
  · exact variation2_6_1
  · exact variation2_7_1
  · exact variation3_0_1
  · exact variation3_1_1
  · exact variation3_2_1
  · exact variation3_3_1
  · exact variation3_4_1
  · exact variation3_5_1
  · exact variation3_6_1
  · exact variation3_7_1
  · exact variation4_0_1
  · exact variation4_1_1
  · exact variation4_2_1
  · exact variation4_3_1
  · exact variation4_4_1
  · exact variation4_5_1
  · exact variation4_6_1
  · exact variation4_7_1
  · exact variation5_0_1
  · exact variation5_1_1
  · exact variation5_2_1
  · exact variation5_3_1
  · exact variation5_4_1
  · exact variation5_5_1
  · exact variation5_6_1
  · exact variation5_7_1
  · exact variation6_0_1
  · exact variation6_1_1
  · exact variation6_2_1
  · exact variation6_3_1
  · exact variation6_4_1
  · exact variation6_5_1
  · exact variation6_6_1
  · exact variation6_7_1
#print axioms variation_tube
end HopfSpec.Round2kArc
