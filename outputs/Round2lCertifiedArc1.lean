import Round2lCompose
import Round2lSeg1Bounds
import Round2lSeg1Links
import Round2lRow1S0B0
import Round2lRow1S0B1
import Round2lRow1S1B0
import Round2lRow1S1B1
import Round2lRow1S2B0
import Round2lRow1S2B1
import Round2lRow1S3B0
import Round2lRow1S3B1
import Round2lRow1S4B0
import Round2lRow1S4B1
import Round2lRow1S5B0
import Round2lRow1S5B1
import Round2lRow1S6B0
import Round2lRow1S6B1
import Round2lRow1S7B0
import Round2lRow1S7B1

namespace HopfSpec.Round2lCertified
open Round2lArc MixedReport

private theorem area : Geometry 1 :=
  ⟨Seg1.cStart,
   Seg1.vStart,
   Seg1.idStart,
   Seg1.cLink,
   Seg1.vLink,
   Seg1.dLink,
   Seg1.cReport,
   Seg1.dReport,
   Seg1.cInlet,
   Seg1.cTube,
   Seg1.cEnd,
   Seg1.inlet_state,
   Seg1.inlet_columns,
   Seg1.strict,
   Seg1.end_state,
   Seg1.end_columns⟩

theorem arc1 : centerAt (index12 1) ∧ derivativeAt (index12 1) := by
  constructor
  · apply center_of_checks 1 area
    · intro s; fin_cases s
      · exact center1_0_0
      · exact center1_1_0
      · exact center1_2_0
      · exact center1_3_0
      · exact center1_4_0
      · exact center1_5_0
      · exact center1_6_0
      · exact center1_7_0
    · intro s; fin_cases s
      · exact center1_0_1
      · exact center1_1_1
      · exact center1_2_1
      · exact center1_3_1
      · exact center1_4_1
      · exact center1_5_1
      · exact center1_6_1
      · exact center1_7_1
  · apply derivative_of_checks 1 area
    · intro s; fin_cases s
      · exact variation1_0_0
      · exact variation1_1_0
      · exact variation1_2_0
      · exact variation1_3_0
      · exact variation1_4_0
      · exact variation1_5_0
      · exact variation1_6_0
      · exact variation1_7_0
    · intro s; fin_cases s
      · exact variation1_0_1
      · exact variation1_1_1
      · exact variation1_2_1
      · exact variation1_3_1
      · exact variation1_4_1
      · exact variation1_5_1
      · exact variation1_6_1
      · exact variation1_7_1

#print axioms arc1
end HopfSpec.Round2lCertified
