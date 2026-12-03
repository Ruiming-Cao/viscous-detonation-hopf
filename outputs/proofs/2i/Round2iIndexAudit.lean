import Round2iArcBoundCore

namespace HopfSpec.Round2iArc
open Round2hTaylor Round2iChain
set_option maxRecDepth 32768
set_option maxHeartbeats 0

/-- The swapped Jacobian entries are already disjoint after one substep:
    row 0, column 1 cannot be compared with the archived row 1, column 0. -/
theorem first_transpose_disjoint :
    (endBox (dir 0 0 1) (dir 0 1 1) 17 0).snd + 1/100 < (columns 0 3 0 1).fst := by
  decide +kernel
#print axioms first_transpose_disjoint
end HopfSpec.Round2iArc
