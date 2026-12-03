import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound14_4 : Bound 14 4 := by decide +kernel
theorem bound14_5 : Bound 14 5 := by decide +kernel
theorem bound14_6 : Bound 14 6 := by decide +kernel
theorem bound14_7 : Bound 14 7 := by decide +kernel
end HopfSpec.Round2mArc
