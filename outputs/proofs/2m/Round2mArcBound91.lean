import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound9_4 : Bound 9 4 := by decide +kernel
theorem bound9_5 : Bound 9 5 := by decide +kernel
theorem bound9_6 : Bound 9 6 := by decide +kernel
theorem bound9_7 : Bound 9 7 := by decide +kernel
end HopfSpec.Round2mArc
