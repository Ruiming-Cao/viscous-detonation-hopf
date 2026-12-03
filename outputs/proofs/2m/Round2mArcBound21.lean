import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound2_4 : Bound 2 4 := by decide +kernel
theorem bound2_5 : Bound 2 5 := by decide +kernel
theorem bound2_6 : Bound 2 6 := by decide +kernel
theorem bound2_7 : Bound 2 7 := by decide +kernel
end HopfSpec.Round2mArc
