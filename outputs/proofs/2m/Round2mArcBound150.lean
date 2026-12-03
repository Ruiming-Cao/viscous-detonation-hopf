import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound15_0 : Bound 15 0 := by decide +kernel
theorem bound15_1 : Bound 15 1 := by decide +kernel
theorem bound15_2 : Bound 15 2 := by decide +kernel
theorem bound15_3 : Bound 15 3 := by decide +kernel
end HopfSpec.Round2mArc
