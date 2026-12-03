import Round2mArcBoundCore
namespace HopfSpec.Round2mArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound7_0 : Bound 7 0 := by decide +kernel
theorem bound7_1 : Bound 7 1 := by decide +kernel
theorem bound7_2 : Bound 7 2 := by decide +kernel
theorem bound7_3 : Bound 7 3 := by decide +kernel
end HopfSpec.Round2mArc
