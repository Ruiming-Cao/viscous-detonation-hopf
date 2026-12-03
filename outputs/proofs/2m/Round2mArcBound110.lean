import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound11_0 : Bound 11 0 := by decide +kernel
theorem bound11_1 : Bound 11 1 := by decide +kernel
theorem bound11_2 : Bound 11 2 := by decide +kernel
theorem bound11_3 : Bound 11 3 := by decide +kernel
end HopfSpec.Round2mArc
