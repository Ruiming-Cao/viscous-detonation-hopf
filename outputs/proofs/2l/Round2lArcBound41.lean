import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound4_4 : Bound 4 4 := by decide +kernel
theorem bound4_5 : Bound 4 5 := by decide +kernel
theorem bound4_6 : Bound 4 6 := by decide +kernel
theorem bound4_7 : Bound 4 7 := by decide +kernel
end HopfSpec.Round2lArc
