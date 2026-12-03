import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound3_0 : Bound 3 0 := by decide +kernel
theorem bound3_1 : Bound 3 1 := by decide +kernel
theorem bound3_2 : Bound 3 2 := by decide +kernel
theorem bound3_3 : Bound 3 3 := by decide +kernel
end HopfSpec.Round2lArc
