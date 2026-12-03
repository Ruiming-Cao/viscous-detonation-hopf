import Round2iArcBoundCore
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound0 : Bound 0 := by decide +kernel
theorem bound1 : Bound 1 := by decide +kernel
theorem bound2 : Bound 2 := by decide +kernel
theorem bound3 : Bound 3 := by decide +kernel
end HopfSpec.Round2iArc
