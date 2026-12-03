import Round2lArcBoundCore
namespace HopfSpec.Round2lArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound7_4 : Bound 7 4 := by decide +kernel
theorem bound7_5 : Bound 7 5 := by decide +kernel
theorem bound7_6 : Bound 7 6 := by decide +kernel
theorem bound7_7 : Bound 7 7 := by decide +kernel
end HopfSpec.Round2lArc
