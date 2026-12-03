import Round2nArcBoundCore
namespace HopfSpec.Round2nArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound0_0 : Bound 0 0 := by decide +kernel
theorem bound0_1 : Bound 0 1 := by decide +kernel
theorem bound0_2 : Bound 0 2 := by decide +kernel
theorem bound0_3 : Bound 0 3 := by decide +kernel
end HopfSpec.Round2nArc
