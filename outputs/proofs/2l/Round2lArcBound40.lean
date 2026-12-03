import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound4_0 : Bound 4 0 := by decide +kernel
theorem bound4_1 : Bound 4 1 := by decide +kernel
theorem bound4_2 : Bound 4 2 := by decide +kernel
theorem bound4_3 : Bound 4 3 := by decide +kernel
end HopfSpec.Round2lArc
