import Round2mCompose
import Round2mSeg4Bounds
import Round2mSeg4Links
import Round2mRow4S0B0
import Round2mRow4S0B1
import Round2mRow4S1B0
import Round2mRow4S1B1
import Round2mRow4S2B0
import Round2mRow4S2B1
import Round2mRow4S3B0
import Round2mRow4S3B1
import Round2mRow4S4B0
import Round2mRow4S4B1
import Round2mRow4S5B0
import Round2mRow4S5B1
import Round2mRow4S6B0
import Round2mRow4S6B1
import Round2mRow4S7B0
import Round2mRow4S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 4 :=
  ⟨Seg4.cStart,
   Seg4.vStart,
   Seg4.idStart,
   Seg4.cLink,
   Seg4.vLink,
   Seg4.dLink,
   Seg4.cReport,
   Seg4.dReport,
   Seg4.cInlet,
   Seg4.cTube,
   Seg4.cEnd,
   Seg4.inlet_state,
   Seg4.inlet_columns,
   Seg4.strict,
   Seg4.end_state,
   Seg4.end_columns⟩

theorem arc4 : centerAt (index18 4) ∧ derivativeAt (index18 4) := by
  constructor
  · apply center_of_checks 4 area
    · intro s; fin_cases s
      · exact center4_0_0
      · exact center4_1_0
      · exact center4_2_0
      · exact center4_3_0
      · exact center4_4_0
      · exact center4_5_0
      · exact center4_6_0
      · exact center4_7_0
    · intro s; fin_cases s
      · exact center4_0_1
      · exact center4_1_1
      · exact center4_2_1
      · exact center4_3_1
      · exact center4_4_1
      · exact center4_5_1
      · exact center4_6_1
      · exact center4_7_1
  · apply derivative_of_checks 4 area
    · intro s; fin_cases s
      · exact variation4_0_0
      · exact variation4_1_0
      · exact variation4_2_0
      · exact variation4_3_0
      · exact variation4_4_0
      · exact variation4_5_0
      · exact variation4_6_0
      · exact variation4_7_0
    · intro s; fin_cases s
      · exact variation4_0_1
      · exact variation4_1_1
      · exact variation4_2_1
      · exact variation4_3_1
      · exact variation4_4_1
      · exact variation4_5_1
      · exact variation4_6_1
      · exact variation4_7_1

#print axioms arc4
end HopfSpec.Round2mCertified
