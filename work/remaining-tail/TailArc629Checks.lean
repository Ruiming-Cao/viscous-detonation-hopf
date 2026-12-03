import TailArc629RowS0B0
import TailArc629RowS0B1
import TailArc629RowS1B0
import TailArc629RowS1B1
import TailArc629RowS2B0
import TailArc629RowS2B1
import TailArc629RowS3B0
import TailArc629RowS3B1
import TailArc629RowS4B0
import TailArc629RowS4B1
import TailArc629RowS5B0
import TailArc629RowS5B1
import TailArc629RowS6B0
import TailArc629RowS6B1
import TailArc629RowS7B0
import TailArc629RowS7B1
import TailArc629RowS8B0
import TailArc629RowS8B1
import TailArc629RowS9B0
import TailArc629RowS9B1
import TailArc629RowS10B0
import TailArc629RowS10B1
import TailArc629RowS11B0
import TailArc629RowS11B1
import TailArc629RowS12B0
import TailArc629RowS12B1
import TailArc629RowS13B0
import TailArc629RowS13B1
import TailArc629RowS14B0
import TailArc629RowS14B1
import TailArc629RowS15B0
import TailArc629RowS15B1
namespace HopfSpec.TailArc629
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem center_point (s : Fin 8) : Round2hTaylor.check physical (cTable s 0) (1/32) 16 64 17 = true := by
  fin_cases s
  · exact center0_0
  · exact center1_0
  · exact center2_0
  · exact center3_0
  · exact center4_0
  · exact center5_0
  · exact center6_0
  · exact center7_0
#print axioms center_point
theorem center_tube (s : Fin 8) : Round2hTaylor.check physical (cTable s 1) (1/32) 16 64 18 = true := by
  fin_cases s
  · exact center0_1
  · exact center1_1
  · exact center2_1
  · exact center3_1
  · exact center4_1
  · exact center5_1
  · exact center6_1
  · exact center7_1
#print axioms center_tube
theorem variation_point (s : Fin 16) : dualCheck physical (table s 0) (dir s 0) (1/64) 16 64 7 = true := by
  fin_cases s
  · exact variation0_0
  · exact variation1_0
  · exact variation2_0
  · exact variation3_0
  · exact variation4_0
  · exact variation5_0
  · exact variation6_0
  · exact variation7_0
  · exact variation8_0
  · exact variation9_0
  · exact variation10_0
  · exact variation11_0
  · exact variation12_0
  · exact variation13_0
  · exact variation14_0
  · exact variation15_0
#print axioms variation_point
theorem variation_tube (s : Fin 16) : dualCheck physical (table s 1) (dir s 1) (1/64) 16 64 8 = true := by
  fin_cases s
  · exact variation0_1
  · exact variation1_1
  · exact variation2_1
  · exact variation3_1
  · exact variation4_1
  · exact variation5_1
  · exact variation6_1
  · exact variation7_1
  · exact variation8_1
  · exact variation9_1
  · exact variation10_1
  · exact variation11_1
  · exact variation12_1
  · exact variation13_1
  · exact variation14_1
  · exact variation15_1
#print axioms variation_tube
end HopfSpec.TailArc629
