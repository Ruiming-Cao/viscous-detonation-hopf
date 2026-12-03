import TailArc574RowS0B0
import TailArc574RowS0B1
import TailArc574RowS1B0
import TailArc574RowS1B1
import TailArc574RowS2B0
import TailArc574RowS2B1
import TailArc574RowS3B0
import TailArc574RowS3B1
import TailArc574RowS4B0
import TailArc574RowS4B1
import TailArc574RowS5B0
import TailArc574RowS5B1
import TailArc574RowS6B0
import TailArc574RowS6B1
import TailArc574RowS7B0
import TailArc574RowS7B1
namespace HopfSpec.TailArc574
open Round2hTaylor Round2jEngine
set_option maxRecDepth 32768
set_option maxHeartbeats 0

theorem center_point (s : Fin 8) : Round2hTaylor.check physical (cTable s 0) (1/32) 16 64 13 = true := by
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
theorem center_tube (s : Fin 8) : Round2hTaylor.check physical (cTable s 1) (1/32) 16 64 14 = true := by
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
theorem variation_point (s : Fin 8) : dualCheck physical (table s 0) (dir s 0) (1/32) 16 64 9 = true := by
  fin_cases s
  · exact variation0_0
  · exact variation1_0
  · exact variation2_0
  · exact variation3_0
  · exact variation4_0
  · exact variation5_0
  · exact variation6_0
  · exact variation7_0
#print axioms variation_point
theorem variation_tube (s : Fin 8) : dualCheck physical (table s 1) (dir s 1) (1/32) 16 64 10 = true := by
  fin_cases s
  · exact variation0_1
  · exact variation1_1
  · exact variation2_1
  · exact variation3_1
  · exact variation4_1
  · exact variation5_1
  · exact variation6_1
  · exact variation7_1
#print axioms variation_tube
end HopfSpec.TailArc574
