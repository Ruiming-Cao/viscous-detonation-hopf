import Round2sPoly1
import Round2sPoly2
import Round2sPoly3
import Round2sNodes

namespace HopfSpec.ColdPoly

def tailCurve : Fin 3 → Curve := ![poly1,poly2,poly3]

theorem tail_checked (i : Fin 3) : localCheck (tailCurve i) := by
  fin_cases i
  · exact checked1
  · exact checked2
  · exact checked3

set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem tail_nodes : ∀ i : Fin 3,
    Round2sNodes.entryOK i.succ (endpointQ (tailCurve i) (-1)) ∧
    Round2sNodes.exitOKAt i.succ (endpointQ (tailCurve i) 1) (5/10^21) := by decide +kernel

#print axioms tail_checked
#print axioms tail_nodes
end HopfSpec.ColdPoly
