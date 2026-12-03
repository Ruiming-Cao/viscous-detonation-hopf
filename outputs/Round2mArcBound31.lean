import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound3_4 : Bound 3 4 := by decide +kernel
theorem bound3_5 : Bound 3 5 := by decide +kernel
theorem bound3_6 : Bound 3 6 := by decide +kernel
theorem bound3_7 : Bound 3 7 := by decide +kernel
end HopfSpec.Round2mArc
