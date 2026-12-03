import Round2kArcBoundCore
namespace HopfSpec.Round2kArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound0_4 : Bound 0 4 := by decide +kernel
theorem bound0_5 : Bound 0 5 := by decide +kernel
theorem bound0_6 : Bound 0 6 := by decide +kernel
theorem bound0_7 : Bound 0 7 := by decide +kernel
end HopfSpec.Round2kArc
