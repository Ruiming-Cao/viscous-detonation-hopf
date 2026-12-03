import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound12_4 : Bound 12 4 := by decide +kernel
theorem bound12_5 : Bound 12 5 := by decide +kernel
theorem bound12_6 : Bound 12 6 := by decide +kernel
theorem bound12_7 : Bound 12 7 := by decide +kernel
end HopfSpec.Round2mArc
