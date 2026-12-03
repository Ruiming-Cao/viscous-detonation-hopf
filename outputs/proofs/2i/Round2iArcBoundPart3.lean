import Round2iArcBoundCore
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound12 : Bound 12 := by decide +kernel
theorem bound13 : Bound 13 := by decide +kernel
theorem bound14 : Bound 14 := by decide +kernel
theorem bound15 : Bound 15 := by decide +kernel
end HopfSpec.Round2iArc
