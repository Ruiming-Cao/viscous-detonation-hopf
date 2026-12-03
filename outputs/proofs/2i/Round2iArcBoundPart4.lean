import Round2iArcBoundCore
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound16 : Bound 16 := by decide +kernel
theorem bound17 : Bound 17 := by decide +kernel
theorem bound18 : Bound 18 := by decide +kernel
theorem bound19 : Bound 19 := by decide +kernel
end HopfSpec.Round2iArc
