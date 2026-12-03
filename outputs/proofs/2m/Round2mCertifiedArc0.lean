import Round2mCompose
import Round2mFirstBounds
import Round2mFirstLinks
import Round2mFirstChecks

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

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

theorem arc0 : centerAt (index18 0) ∧ derivativeAt (index18 0) := by
  constructor
  · exact center_of_checks 0 area first_center_point first_center_tube
  · exact derivative_of_checks 0 area first_variation_point first_variation_tube

#print axioms arc0
end HopfSpec.Round2mCertified
