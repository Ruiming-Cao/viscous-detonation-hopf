import Round2kArcBoundCore
namespace HopfSpec.Round2kArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound1_4 : Bound 1 4 := by decide +kernel
theorem bound1_5 : Bound 1 5 := by decide +kernel
theorem bound1_6 : Bound 1 6 := by decide +kernel
theorem bound1_7 : Bound 1 7 := by decide +kernel
end HopfSpec.Round2kArc
