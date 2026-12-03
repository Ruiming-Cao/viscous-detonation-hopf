import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound12_0 : Bound 12 0 := by decide +kernel
theorem bound12_1 : Bound 12 1 := by decide +kernel
theorem bound12_2 : Bound 12 2 := by decide +kernel
theorem bound12_3 : Bound 12 3 := by decide +kernel
end HopfSpec.Round2mArc
