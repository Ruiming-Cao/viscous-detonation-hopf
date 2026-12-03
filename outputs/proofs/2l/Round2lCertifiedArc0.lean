import Round2lCompose
import Round2lFirstBounds
import Round2lFirstLinks
import Round2lFirstChecks

namespace HopfSpec.Round2lCertified
open Round2lArc MixedReport

private theorem area : Geometry 0 :=
  ⟨First.cStart,
   First.vStart,
   First.idStart,
   First.cLink,
   First.vLink,
   First.dLink,
   First.cReport,
   First.dReport,
   First.cInlet,
   First.cTube,
   First.cEnd,
   First.inlet_state,
   First.inlet_columns,
   First.strict,
   First.end_state,
   First.end_columns⟩

theorem arc0 : centerAt (index12 0) ∧ derivativeAt (index12 0) := by
  constructor
  · exact center_of_checks 0 area first_center_point first_center_tube
  · exact derivative_of_checks 0 area first_variation_point first_variation_tube

#print axioms arc0
end HopfSpec.Round2lCertified
