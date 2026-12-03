import Round2mCompose
import Round2mSeg14Bounds
import Round2mSeg14Links
import Round2mRow14S0B0
import Round2mRow14S0B1
import Round2mRow14S1B0
import Round2mRow14S1B1
import Round2mRow14S2B0
import Round2mRow14S2B1
import Round2mRow14S3B0
import Round2mRow14S3B1
import Round2mRow14S4B0
import Round2mRow14S4B1
import Round2mRow14S5B0
import Round2mRow14S5B1
import Round2mRow14S6B0
import Round2mRow14S6B1
import Round2mRow14S7B0
import Round2mRow14S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 14 :=
  ⟨Seg14.cStart,
   Seg14.vStart,
   Seg14.idStart,
   Seg14.cLink,
   Seg14.vLink,
   Seg14.dLink,
   Seg14.cReport,
   Seg14.dReport,
   Seg14.cInlet,
   Seg14.cTube,
   Seg14.cEnd,
   Seg14.inlet_state,
   Seg14.inlet_columns,
   Seg14.strict,
   Seg14.end_state,
   Seg14.end_columns⟩

theorem arc14 : centerAt (index18 14) ∧ derivativeAt (index18 14) := by
  constructor
  · apply center_of_checks 14 area
    · intro s; fin_cases s
      · exact center14_0_0
      · exact center14_1_0
      · exact center14_2_0
      · exact center14_3_0
      · exact center14_4_0
      · exact center14_5_0
      · exact center14_6_0
      · exact center14_7_0
    · intro s; fin_cases s
      · exact center14_0_1
      · exact center14_1_1
      · exact center14_2_1
      · exact center14_3_1
      · exact center14_4_1
      · exact center14_5_1
      · exact center14_6_1
      · exact center14_7_1
  · apply derivative_of_checks 14 area
    · intro s; fin_cases s
      · exact variation14_0_0
      · exact variation14_1_0
      · exact variation14_2_0
      · exact variation14_3_0
      · exact variation14_4_0
      · exact variation14_5_0
      · exact variation14_6_0
      · exact variation14_7_0
    · intro s; fin_cases s
      · exact variation14_0_1
      · exact variation14_1_1
      · exact variation14_2_1
      · exact variation14_3_1
      · exact variation14_4_1
      · exact variation14_5_1
      · exact variation14_6_1
      · exact variation14_7_1

#print axioms arc14
end HopfSpec.Round2mCertified
