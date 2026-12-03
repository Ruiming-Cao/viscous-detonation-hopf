import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound10_4 : Bound 10 4 := by decide +kernel
theorem bound10_5 : Bound 10 5 := by decide +kernel
theorem bound10_6 : Bound 10 6 := by decide +kernel
theorem bound10_7 : Bound 10 7 := by decide +kernel
end HopfSpec.Round2lArc
