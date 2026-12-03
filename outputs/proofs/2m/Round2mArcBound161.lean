import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound16_4 : Bound 16 4 := by decide +kernel
theorem bound16_5 : Bound 16 5 := by decide +kernel
theorem bound16_6 : Bound 16 6 := by decide +kernel
theorem bound16_7 : Bound 16 7 := by decide +kernel
end HopfSpec.Round2mArc
