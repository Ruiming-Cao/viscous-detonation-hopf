import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound5_0 : Bound 5 0 := by decide +kernel
theorem bound5_1 : Bound 5 1 := by decide +kernel
theorem bound5_2 : Bound 5 2 := by decide +kernel
theorem bound5_3 : Bound 5 3 := by decide +kernel
end HopfSpec.Round2mArc
