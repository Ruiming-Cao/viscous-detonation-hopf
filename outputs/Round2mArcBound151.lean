import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound15_4 : Bound 15 4 := by decide +kernel
theorem bound15_5 : Bound 15 5 := by decide +kernel
theorem bound15_6 : Bound 15 6 := by decide +kernel
theorem bound15_7 : Bound 15 7 := by decide +kernel
end HopfSpec.Round2mArc
