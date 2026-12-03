import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound5_4 : Bound 5 4 := by decide +kernel
theorem bound5_5 : Bound 5 5 := by decide +kernel
theorem bound5_6 : Bound 5 6 := by decide +kernel
theorem bound5_7 : Bound 5 7 := by decide +kernel
end HopfSpec.Round2mArc
