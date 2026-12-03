import Round2iArcBoundCore
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound24 : Bound 24 := by decide +kernel
theorem bound25 : Bound 25 := by decide +kernel
theorem bound26 : Bound 26 := by decide +kernel
theorem bound27 : Bound 27 := by decide +kernel
end HopfSpec.Round2iArc
