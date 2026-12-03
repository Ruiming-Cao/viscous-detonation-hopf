import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound6_0 : Bound 6 0 := by decide +kernel
theorem bound6_1 : Bound 6 1 := by decide +kernel
theorem bound6_2 : Bound 6 2 := by decide +kernel
theorem bound6_3 : Bound 6 3 := by decide +kernel
end HopfSpec.Round2mArc
