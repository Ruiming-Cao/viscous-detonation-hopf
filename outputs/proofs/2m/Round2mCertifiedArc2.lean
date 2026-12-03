import Round2mCompose
import Round2mSeg2Bounds
import Round2mSeg2Links
import Round2mRow2S0B0
import Round2mRow2S0B1
import Round2mRow2S1B0
import Round2mRow2S1B1
import Round2mRow2S2B0
import Round2mRow2S2B1
import Round2mRow2S3B0
import Round2mRow2S3B1
import Round2mRow2S4B0
import Round2mRow2S4B1
import Round2mRow2S5B0
import Round2mRow2S5B1
import Round2mRow2S6B0
import Round2mRow2S6B1
import Round2mRow2S7B0
import Round2mRow2S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 2 :=
  ⟨Seg2.cStart,
   Seg2.vStart,
   Seg2.idStart,
   Seg2.cLink,
   Seg2.vLink,
   Seg2.dLink,
   Seg2.cReport,
   Seg2.dReport,
   Seg2.cInlet,
   Seg2.cTube,
   Seg2.cEnd,
   Seg2.inlet_state,
   Seg2.inlet_columns,
   Seg2.strict,
   Seg2.end_state,
   Seg2.end_columns⟩

theorem arc2 : centerAt (index18 2) ∧ derivativeAt (index18 2) := by
  constructor
  · apply center_of_checks 2 area
    · intro s; fin_cases s
      · exact center2_0_0
      · exact center2_1_0
      · exact center2_2_0
      · exact center2_3_0
      · exact center2_4_0
      · exact center2_5_0
      · exact center2_6_0
      · exact center2_7_0
    · intro s; fin_cases s
      · exact center2_0_1
      · exact center2_1_1
      · exact center2_2_1
      · exact center2_3_1
      · exact center2_4_1
      · exact center2_5_1
      · exact center2_6_1
      · exact center2_7_1
  · apply derivative_of_checks 2 area
    · intro s; fin_cases s
      · exact variation2_0_0
      · exact variation2_1_0
      · exact variation2_2_0
      · exact variation2_3_0
      · exact variation2_4_0
      · exact variation2_5_0
      · exact variation2_6_0
      · exact variation2_7_0
    · intro s; fin_cases s
      · exact variation2_0_1
      · exact variation2_1_1
      · exact variation2_2_1
      · exact variation2_3_1
      · exact variation2_4_1
      · exact variation2_5_1
      · exact variation2_6_1
      · exact variation2_7_1

#print axioms arc2
end HopfSpec.Round2mCertified
