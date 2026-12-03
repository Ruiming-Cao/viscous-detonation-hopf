import Round2mCompose
import Round2mSeg10Bounds
import Round2mSeg10Links
import Round2mRow10S0B0
import Round2mRow10S0B1
import Round2mRow10S1B0
import Round2mRow10S1B1
import Round2mRow10S2B0
import Round2mRow10S2B1
import Round2mRow10S3B0
import Round2mRow10S3B1
import Round2mRow10S4B0
import Round2mRow10S4B1
import Round2mRow10S5B0
import Round2mRow10S5B1
import Round2mRow10S6B0
import Round2mRow10S6B1
import Round2mRow10S7B0
import Round2mRow10S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 10 :=
  ⟨Seg10.cStart,
   Seg10.vStart,
   Seg10.idStart,
   Seg10.cLink,
   Seg10.vLink,
   Seg10.dLink,
   Seg10.cReport,
   Seg10.dReport,
   Seg10.cInlet,
   Seg10.cTube,
   Seg10.cEnd,
   Seg10.inlet_state,
   Seg10.inlet_columns,
   Seg10.strict,
   Seg10.end_state,
   Seg10.end_columns⟩

theorem arc10 : centerAt (index18 10) ∧ derivativeAt (index18 10) := by
  constructor
  · apply center_of_checks 10 area
    · intro s; fin_cases s
      · exact center10_0_0
      · exact center10_1_0
      · exact center10_2_0
      · exact center10_3_0
      · exact center10_4_0
      · exact center10_5_0
      · exact center10_6_0
      · exact center10_7_0
    · intro s; fin_cases s
      · exact center10_0_1
      · exact center10_1_1
      · exact center10_2_1
      · exact center10_3_1
      · exact center10_4_1
      · exact center10_5_1
      · exact center10_6_1
      · exact center10_7_1
  · apply derivative_of_checks 10 area
    · intro s; fin_cases s
      · exact variation10_0_0
      · exact variation10_1_0
      · exact variation10_2_0
      · exact variation10_3_0
      · exact variation10_4_0
      · exact variation10_5_0
      · exact variation10_6_0
      · exact variation10_7_0
    · intro s; fin_cases s
      · exact variation10_0_1
      · exact variation10_1_1
      · exact variation10_2_1
      · exact variation10_3_1
      · exact variation10_4_1
      · exact variation10_5_1
      · exact variation10_6_1
      · exact variation10_7_1

#print axioms arc10
end HopfSpec.Round2mCertified
