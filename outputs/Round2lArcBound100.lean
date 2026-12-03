import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound10_0 : Bound 10 0 := by decide +kernel
theorem bound10_1 : Bound 10 1 := by decide +kernel
theorem bound10_2 : Bound 10 2 := by decide +kernel
theorem bound10_3 : Bound 10 3 := by decide +kernel
end HopfSpec.Round2lArc
