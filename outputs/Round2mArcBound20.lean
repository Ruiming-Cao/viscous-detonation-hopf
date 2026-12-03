import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound2_0 : Bound 2 0 := by decide +kernel
theorem bound2_1 : Bound 2 1 := by decide +kernel
theorem bound2_2 : Bound 2 2 := by decide +kernel
theorem bound2_3 : Bound 2 3 := by decide +kernel
end HopfSpec.Round2mArc
