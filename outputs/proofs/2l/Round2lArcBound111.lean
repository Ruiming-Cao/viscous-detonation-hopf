import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound11_4 : Bound 11 4 := by decide +kernel
theorem bound11_5 : Bound 11 5 := by decide +kernel
theorem bound11_6 : Bound 11 6 := by decide +kernel
theorem bound11_7 : Bound 11 7 := by decide +kernel
end HopfSpec.Round2lArc
