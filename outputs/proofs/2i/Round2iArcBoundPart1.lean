import Round2iArcBoundCore
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound4 : Bound 4 := by decide +kernel
theorem bound5 : Bound 5 := by decide +kernel
theorem bound6 : Bound 6 := by decide +kernel
theorem bound7 : Bound 7 := by decide +kernel
end HopfSpec.Round2iArc
