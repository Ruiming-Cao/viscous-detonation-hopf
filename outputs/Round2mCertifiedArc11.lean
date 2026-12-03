import Round2mCompose
import Round2mSeg11Bounds
import Round2mSeg11Links
import Round2mRow11S0B0
import Round2mRow11S0B1
import Round2mRow11S1B0
import Round2mRow11S1B1
import Round2mRow11S2B0
import Round2mRow11S2B1
import Round2mRow11S3B0
import Round2mRow11S3B1
import Round2mRow11S4B0
import Round2mRow11S4B1
import Round2mRow11S5B0
import Round2mRow11S5B1
import Round2mRow11S6B0
import Round2mRow11S6B1
import Round2mRow11S7B0
import Round2mRow11S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 11 :=
  ⟨Seg11.cStart,
   Seg11.vStart,
   Seg11.idStart,
   Seg11.cLink,
   Seg11.vLink,
   Seg11.dLink,
   Seg11.cReport,
   Seg11.dReport,
   Seg11.cInlet,
   Seg11.cTube,
   Seg11.cEnd,
   Seg11.inlet_state,
   Seg11.inlet_columns,
   Seg11.strict,
   Seg11.end_state,
   Seg11.end_columns⟩

theorem arc11 : centerAt (index18 11) ∧ derivativeAt (index18 11) := by
  constructor
  · apply center_of_checks 11 area
    · intro s; fin_cases s
      · exact center11_0_0
      · exact center11_1_0
      · exact center11_2_0
      · exact center11_3_0
      · exact center11_4_0
      · exact center11_5_0
      · exact center11_6_0
      · exact center11_7_0
    · intro s; fin_cases s
      · exact center11_0_1
      · exact center11_1_1
      · exact center11_2_1
      · exact center11_3_1
      · exact center11_4_1
      · exact center11_5_1
      · exact center11_6_1
      · exact center11_7_1
  · apply derivative_of_checks 11 area
    · intro s; fin_cases s
      · exact variation11_0_0
      · exact variation11_1_0
      · exact variation11_2_0
      · exact variation11_3_0
      · exact variation11_4_0
      · exact variation11_5_0
      · exact variation11_6_0
      · exact variation11_7_0
    · intro s; fin_cases s
      · exact variation11_0_1
      · exact variation11_1_1
      · exact variation11_2_1
      · exact variation11_3_1
      · exact variation11_4_1
      · exact variation11_5_1
      · exact variation11_6_1
      · exact variation11_7_1

#print axioms arc11
end HopfSpec.Round2mCertified
