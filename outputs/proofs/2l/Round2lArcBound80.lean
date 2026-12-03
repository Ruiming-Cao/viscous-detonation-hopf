import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound8_0 : Bound 8 0 := by decide +kernel
theorem bound8_1 : Bound 8 1 := by decide +kernel
theorem bound8_2 : Bound 8 2 := by decide +kernel
theorem bound8_3 : Bound 8 3 := by decide +kernel
end HopfSpec.Round2lArc
