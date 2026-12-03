import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound17_0 : Bound 17 0 := by decide +kernel
theorem bound17_1 : Bound 17 1 := by decide +kernel
theorem bound17_2 : Bound 17 2 := by decide +kernel
theorem bound17_3 : Bound 17 3 := by decide +kernel
end HopfSpec.Round2mArc
