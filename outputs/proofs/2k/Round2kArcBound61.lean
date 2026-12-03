import Round2kArcBoundCore
namespace HopfSpec.Round2kArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound6_4 : Bound 6 4 := by decide +kernel
theorem bound6_5 : Bound 6 5 := by decide +kernel
theorem bound6_6 : Bound 6 6 := by decide +kernel
theorem bound6_7 : Bound 6 7 := by decide +kernel
end HopfSpec.Round2kArc
