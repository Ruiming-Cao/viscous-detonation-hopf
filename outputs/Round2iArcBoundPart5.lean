import Round2iArcBoundCore
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound20 : Bound 20 := by decide +kernel
theorem bound21 : Bound 21 := by decide +kernel
theorem bound22 : Bound 22 := by decide +kernel
theorem bound23 : Bound 23 := by decide +kernel
end HopfSpec.Round2iArc
