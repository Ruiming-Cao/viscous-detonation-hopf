import Round2mCompose
import Round2mSeg16Bounds
import Round2mSeg16Links
import Round2mRow16S0B0
import Round2mRow16S0B1
import Round2mRow16S1B0
import Round2mRow16S1B1
import Round2mRow16S2B0
import Round2mRow16S2B1
import Round2mRow16S3B0
import Round2mRow16S3B1
import Round2mRow16S4B0
import Round2mRow16S4B1
import Round2mRow16S5B0
import Round2mRow16S5B1
import Round2mRow16S6B0
import Round2mRow16S6B1
import Round2mRow16S7B0
import Round2mRow16S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 16 :=
  ⟨Seg16.cStart,
   Seg16.vStart,
   Seg16.idStart,
   Seg16.cLink,
   Seg16.vLink,
   Seg16.dLink,
   Seg16.cReport,
   Seg16.dReport,
   Seg16.cInlet,
   Seg16.cTube,
   Seg16.cEnd,
   Seg16.inlet_state,
   Seg16.inlet_columns,
   Seg16.strict,
   Seg16.end_state,
   Seg16.end_columns⟩

theorem arc16 : centerAt (index18 16) ∧ derivativeAt (index18 16) := by
  constructor
  · apply center_of_checks 16 area
    · intro s; fin_cases s
      · exact center16_0_0
      · exact center16_1_0
      · exact center16_2_0
      · exact center16_3_0
      · exact center16_4_0
      · exact center16_5_0
      · exact center16_6_0
      · exact center16_7_0
    · intro s; fin_cases s
      · exact center16_0_1
      · exact center16_1_1
      · exact center16_2_1
      · exact center16_3_1
      · exact center16_4_1
      · exact center16_5_1
      · exact center16_6_1
      · exact center16_7_1
  · apply derivative_of_checks 16 area
    · intro s; fin_cases s
      · exact variation16_0_0
      · exact variation16_1_0
      · exact variation16_2_0
      · exact variation16_3_0
      · exact variation16_4_0
      · exact variation16_5_0
      · exact variation16_6_0
      · exact variation16_7_0
    · intro s; fin_cases s
      · exact variation16_0_1
      · exact variation16_1_1
      · exact variation16_2_1
      · exact variation16_3_1
      · exact variation16_4_1
      · exact variation16_5_1
      · exact variation16_6_1
      · exact variation16_7_1

#print axioms arc16
end HopfSpec.Round2mCertified
