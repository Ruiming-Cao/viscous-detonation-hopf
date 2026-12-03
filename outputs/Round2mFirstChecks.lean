import Round2mRow0S0B0
import Round2mRow0S0B1
import Round2mRow0S1B0
import Round2mRow0S1B1
import Round2mRow0S2B0
import Round2mRow0S2B1
import Round2mRow0S3B0
import Round2mRow0S3B1
import Round2mRow0S4B0
import Round2mRow0S4B1
import Round2mRow0S5B0
import Round2mRow0S5B1
import Round2mRow0S6B0
import Round2mRow0S6B1
import Round2mRow0S7B0
import Round2mRow0S7B1
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
theorem first_center_point (s : Fin 8) : Round2hTaylor.check physical (cTable 0 s 0) (1/32) 16 64 15=true := by
  fin_cases s
  · exact center0_0_0
  · exact center0_1_0
  · exact center0_2_0
  · exact center0_3_0
  · exact center0_4_0
  · exact center0_5_0
  · exact center0_6_0
  · exact center0_7_0
#print axioms first_center_point
theorem first_center_tube (s : Fin 8) : Round2hTaylor.check physical (cTable 0 s 1) (1/32) 16 64 16=true := by
  fin_cases s
  · exact center0_0_1
  · exact center0_1_1
  · exact center0_2_1
  · exact center0_3_1
  · exact center0_4_1
  · exact center0_5_1
  · exact center0_6_1
  · exact center0_7_1
#print axioms first_center_tube
theorem first_variation_point (s : Fin 8) : dualCheck physical (table 0 s 0) (dir 0 s 0) (1/32) 16 64 11=true := by
  fin_cases s
  · exact variation0_0_0
  · exact variation0_1_0
  · exact variation0_2_0
  · exact variation0_3_0
  · exact variation0_4_0
  · exact variation0_5_0
  · exact variation0_6_0
  · exact variation0_7_0
#print axioms first_variation_point
theorem first_variation_tube (s : Fin 8) : dualCheck physical (table 0 s 1) (dir 0 s 1) (1/32) 16 64 12=true := by
  fin_cases s
  · exact variation0_0_1
  · exact variation0_1_1
  · exact variation0_2_1
  · exact variation0_3_1
  · exact variation0_4_1
  · exact variation0_5_1
  · exact variation0_6_1
  · exact variation0_7_1
#print axioms first_variation_tube
end HopfSpec.Round2mArc
