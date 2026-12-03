import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound8_4 : Bound 8 4 := by decide +kernel
theorem bound8_5 : Bound 8 5 := by decide +kernel
theorem bound8_6 : Bound 8 6 := by decide +kernel
theorem bound8_7 : Bound 8 7 := by decide +kernel
end HopfSpec.Round2lArc
