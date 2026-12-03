import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound1_0 : Bound 1 0 := by decide +kernel
theorem bound1_1 : Bound 1 1 := by decide +kernel
theorem bound1_2 : Bound 1 2 := by decide +kernel
theorem bound1_3 : Bound 1 3 := by decide +kernel
end HopfSpec.Round2mArc
