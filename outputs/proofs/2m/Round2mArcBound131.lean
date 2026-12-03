import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound13_4 : Bound 13 4 := by decide +kernel
theorem bound13_5 : Bound 13 5 := by decide +kernel
theorem bound13_6 : Bound 13 6 := by decide +kernel
theorem bound13_7 : Bound 13 7 := by decide +kernel
end HopfSpec.Round2mArc
