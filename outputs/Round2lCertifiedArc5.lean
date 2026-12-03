import Round2lCompose
import Round2lSeg5Bounds
import Round2lSeg5Links
import Round2lRow5S0B0
import Round2lRow5S0B1
import Round2lRow5S1B0
import Round2lRow5S1B1
import Round2lRow5S2B0
import Round2lRow5S2B1
import Round2lRow5S3B0
import Round2lRow5S3B1
import Round2lRow5S4B0
import Round2lRow5S4B1
import Round2lRow5S5B0
import Round2lRow5S5B1
import Round2lRow5S6B0
import Round2lRow5S6B1
import Round2lRow5S7B0
import Round2lRow5S7B1

namespace HopfSpec.Round2lCertified
open Round2lArc MixedReport

private theorem area : Geometry 5 :=
  ⟨Seg5.cStart,
   Seg5.vStart,
   Seg5.idStart,
   Seg5.cLink,
   Seg5.vLink,
   Seg5.dLink,
   Seg5.cReport,
   Seg5.dReport,
   Seg5.cInlet,
   Seg5.cTube,
   Seg5.cEnd,
   Seg5.inlet_state,
   Seg5.inlet_columns,
   Seg5.strict,
   Seg5.end_state,
   Seg5.end_columns⟩

theorem arc5 : centerAt (index12 5) ∧ derivativeAt (index12 5) := by
  constructor
  · apply center_of_checks 5 area
    · intro s; fin_cases s
      · exact center5_0_0
      · exact center5_1_0
      · exact center5_2_0
      · exact center5_3_0
      · exact center5_4_0
      · exact center5_5_0
      · exact center5_6_0
      · exact center5_7_0
    · intro s; fin_cases s
      · exact center5_0_1
      · exact center5_1_1
      · exact center5_2_1
      · exact center5_3_1
      · exact center5_4_1
      · exact center5_5_1
      · exact center5_6_1
      · exact center5_7_1
  · apply derivative_of_checks 5 area
    · intro s; fin_cases s
      · exact variation5_0_0
      · exact variation5_1_0
      · exact variation5_2_0
      · exact variation5_3_0
      · exact variation5_4_0
      · exact variation5_5_0
      · exact variation5_6_0
      · exact variation5_7_0
    · intro s; fin_cases s
      · exact variation5_0_1
      · exact variation5_1_1
      · exact variation5_2_1
      · exact variation5_3_1
      · exact variation5_4_1
      · exact variation5_5_1
      · exact variation5_6_1
      · exact variation5_7_1

#print axioms arc5
end HopfSpec.Round2lCertified
