import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound16_0 : Bound 16 0 := by decide +kernel
theorem bound16_1 : Bound 16 1 := by decide +kernel
theorem bound16_2 : Bound 16 2 := by decide +kernel
theorem bound16_3 : Bound 16 3 := by decide +kernel
end HopfSpec.Round2mArc
