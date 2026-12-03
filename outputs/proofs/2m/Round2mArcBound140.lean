import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound14_0 : Bound 14 0 := by decide +kernel
theorem bound14_1 : Bound 14 1 := by decide +kernel
theorem bound14_2 : Bound 14 2 := by decide +kernel
theorem bound14_3 : Bound 14 3 := by decide +kernel
end HopfSpec.Round2mArc
