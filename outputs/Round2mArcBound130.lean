import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound13_0 : Bound 13 0 := by decide +kernel
theorem bound13_1 : Bound 13 1 := by decide +kernel
theorem bound13_2 : Bound 13 2 := by decide +kernel
theorem bound13_3 : Bound 13 3 := by decide +kernel
end HopfSpec.Round2mArc
