import Round2nArcData
namespace HopfSpec.Round2nArc
open Round2hTaylor
set_option maxRecDepth 32768
set_option maxHeartbeats 0
/-- The ninth-order candidate for the first whole-box step already exceeds
the available lower endpoint, so the tenth-order tube term matters here. -/
theorem ninth_lower_misses :
    (endBox (table 0 0 0) (table 0 0 1) 8 0).fst + 7/10^18 <
      (state 0 0 3 0).fst := by decide +kernel
end HopfSpec.Round2nArc
