import Round2jRow0S0B0
import Round2jRow0S0B1
import Round2jRow0S1B0
import Round2jRow0S1B1
import Round2jRow0S2B0
import Round2jRow0S2B1
import Round2jRow0S3B0
import Round2jRow0S3B1
import Round2jRow0S4B0
import Round2jRow0S4B1
import Round2jRow0S5B0
import Round2jRow0S5B1
import Round2jRow0S6B0
import Round2jRow0S6B1
import Round2jRow0S7B0
import Round2jRow0S7B1
import Round2jRow1S0B0
import Round2jRow1S0B1
import Round2jRow1S1B0
import Round2jRow1S1B1
import Round2jRow1S2B0
import Round2jRow1S2B1
import Round2jRow1S3B0
import Round2jRow1S3B1
import Round2jRow1S4B0
import Round2jRow1S4B1
import Round2jRow1S5B0
import Round2jRow1S5B1
import Round2jRow1S6B0
import Round2jRow1S6B1
import Round2jRow1S7B0
import Round2jRow1S7B1
import Round2jRow2S0B0
import Round2jRow2S0B1
import Round2jRow2S1B0
import Round2jRow2S1B1
import Round2jRow2S2B0
import Round2jRow2S2B1
import Round2jRow2S3B0
import Round2jRow2S3B1
import Round2jRow2S4B0
import Round2jRow2S4B1
import Round2jRow2S5B0
import Round2jRow2S5B1
import Round2jRow2S6B0
import Round2jRow2S6B1
import Round2jRow2S7B0
import Round2jRow2S7B1
import Round2jRow3S0B0
import Round2jRow3S0B1
import Round2jRow3S1B0
import Round2jRow3S1B1
import Round2jRow3S2B0
import Round2jRow3S2B1
import Round2jRow3S3B0
import Round2jRow3S3B1
import Round2jRow3S4B0
import Round2jRow3S4B1
import Round2jRow3S5B0
import Round2jRow3S5B1
import Round2jRow3S6B0
import Round2jRow3S6B1
import Round2jRow3S7B0
import Round2jRow3S7B1
namespace HopfSpec.Round2jArc
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem center_point (i : Fin 4) (s : Fin 8) : Round2hTaylor.check physical (cTable i s 0) (1/32) 16 64 13=true := by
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
#print axioms center_point
theorem center_tube (i : Fin 4) (s : Fin 8) : Round2hTaylor.check physical (cTable i s 1) (1/32) 16 64 14=true := by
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
#print axioms center_tube
theorem variation_point (i : Fin 4) (s : Fin 8) : dualCheck physical (table i s 0) (dir i s 0) (1/32) 16 64 11=true := by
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
#print axioms variation_point
theorem variation_tube (i : Fin 4) (s : Fin 8) : dualCheck physical (table i s 1) (dir i s 1) (1/32) 16 64 12=true := by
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
#print axioms variation_tube
end HopfSpec.Round2jArc
