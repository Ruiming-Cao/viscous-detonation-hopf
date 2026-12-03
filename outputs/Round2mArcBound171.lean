import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound17_4 : Bound 17 4 := by decide +kernel
theorem bound17_5 : Bound 17 5 := by decide +kernel
theorem bound17_6 : Bound 17 6 := by decide +kernel
theorem bound17_7 : Bound 17 7 := by decide +kernel
end HopfSpec.Round2mArc
