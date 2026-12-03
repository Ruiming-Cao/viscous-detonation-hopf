import Round2mCompose
import Round2mSeg15Bounds
import Round2mSeg15Links
import Round2mRow15S0B0
import Round2mRow15S0B1
import Round2mRow15S1B0
import Round2mRow15S1B1
import Round2mRow15S2B0
import Round2mRow15S2B1
import Round2mRow15S3B0
import Round2mRow15S3B1
import Round2mRow15S4B0
import Round2mRow15S4B1
import Round2mRow15S5B0
import Round2mRow15S5B1
import Round2mRow15S6B0
import Round2mRow15S6B1
import Round2mRow15S7B0
import Round2mRow15S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 15 :=
  ⟨Seg15.cStart,
   Seg15.vStart,
   Seg15.idStart,
   Seg15.cLink,
   Seg15.vLink,
   Seg15.dLink,
   Seg15.cReport,
   Seg15.dReport,
   Seg15.cInlet,
   Seg15.cTube,
   Seg15.cEnd,
   Seg15.inlet_state,
   Seg15.inlet_columns,
   Seg15.strict,
   Seg15.end_state,
   Seg15.end_columns⟩

theorem arc15 : centerAt (index18 15) ∧ derivativeAt (index18 15) := by
  constructor
  · apply center_of_checks 15 area
    · intro s; fin_cases s
      · exact center15_0_0
      · exact center15_1_0
      · exact center15_2_0
      · exact center15_3_0
      · exact center15_4_0
      · exact center15_5_0
      · exact center15_6_0
      · exact center15_7_0
    · intro s; fin_cases s
      · exact center15_0_1
      · exact center15_1_1
      · exact center15_2_1
      · exact center15_3_1
      · exact center15_4_1
      · exact center15_5_1
      · exact center15_6_1
      · exact center15_7_1
  · apply derivative_of_checks 15 area
    · intro s; fin_cases s
      · exact variation15_0_0
      · exact variation15_1_0
      · exact variation15_2_0
      · exact variation15_3_0
      · exact variation15_4_0
      · exact variation15_5_0
      · exact variation15_6_0
      · exact variation15_7_0
    · intro s; fin_cases s
      · exact variation15_0_1
      · exact variation15_1_1
      · exact variation15_2_1
      · exact variation15_3_1
      · exact variation15_4_1
      · exact variation15_5_1
      · exact variation15_6_1
      · exact variation15_7_1

#print axioms arc15
end HopfSpec.Round2mCertified
