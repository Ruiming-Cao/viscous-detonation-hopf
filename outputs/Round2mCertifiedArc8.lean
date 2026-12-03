import Round2mCompose
import Round2mSeg8Bounds
import Round2mSeg8Links
import Round2mRow8S0B0
import Round2mRow8S0B1
import Round2mRow8S1B0
import Round2mRow8S1B1
import Round2mRow8S2B0
import Round2mRow8S2B1
import Round2mRow8S3B0
import Round2mRow8S3B1
import Round2mRow8S4B0
import Round2mRow8S4B1
import Round2mRow8S5B0
import Round2mRow8S5B1
import Round2mRow8S6B0
import Round2mRow8S6B1
import Round2mRow8S7B0
import Round2mRow8S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 8 :=
  ⟨Seg8.cStart,
   Seg8.vStart,
   Seg8.idStart,
   Seg8.cLink,
   Seg8.vLink,
   Seg8.dLink,
   Seg8.cReport,
   Seg8.dReport,
   Seg8.cInlet,
   Seg8.cTube,
   Seg8.cEnd,
   Seg8.inlet_state,
   Seg8.inlet_columns,
   Seg8.strict,
   Seg8.end_state,
   Seg8.end_columns⟩

theorem arc8 : centerAt (index18 8) ∧ derivativeAt (index18 8) := by
  constructor
  · apply center_of_checks 8 area
    · intro s; fin_cases s
      · exact center8_0_0
      · exact center8_1_0
      · exact center8_2_0
      · exact center8_3_0
      · exact center8_4_0
      · exact center8_5_0
      · exact center8_6_0
      · exact center8_7_0
    · intro s; fin_cases s
      · exact center8_0_1
      · exact center8_1_1
      · exact center8_2_1
      · exact center8_3_1
      · exact center8_4_1
      · exact center8_5_1
      · exact center8_6_1
      · exact center8_7_1
  · apply derivative_of_checks 8 area
    · intro s; fin_cases s
      · exact variation8_0_0
      · exact variation8_1_0
      · exact variation8_2_0
      · exact variation8_3_0
      · exact variation8_4_0
      · exact variation8_5_0
      · exact variation8_6_0
      · exact variation8_7_0
    · intro s; fin_cases s
      · exact variation8_0_1
      · exact variation8_1_1
      · exact variation8_2_1
      · exact variation8_3_1
      · exact variation8_4_1
      · exact variation8_5_1
      · exact variation8_6_1
      · exact variation8_7_1

#print axioms arc8
end HopfSpec.Round2mCertified
