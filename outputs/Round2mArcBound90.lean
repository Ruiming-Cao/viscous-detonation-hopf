import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound9_0 : Bound 9 0 := by decide +kernel
theorem bound9_1 : Bound 9 1 := by decide +kernel
theorem bound9_2 : Bound 9 2 := by decide +kernel
theorem bound9_3 : Bound 9 3 := by decide +kernel
end HopfSpec.Round2mArc
