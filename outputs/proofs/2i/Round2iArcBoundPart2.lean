import Round2iArcBoundCore
namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem bound8 : Bound 8 := by decide +kernel
theorem bound9 : Bound 9 := by decide +kernel
theorem bound10 : Bound 10 := by decide +kernel
theorem bound11 : Bound 11 := by decide +kernel
end HopfSpec.Round2iArc
