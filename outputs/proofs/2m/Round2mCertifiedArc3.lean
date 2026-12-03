import Round2mCompose
import Round2mSeg3Bounds
import Round2mSeg3Links
import Round2mRow3S0B0
import Round2mRow3S0B1
import Round2mRow3S1B0
import Round2mRow3S1B1
import Round2mRow3S2B0
import Round2mRow3S2B1
import Round2mRow3S3B0
import Round2mRow3S3B1
import Round2mRow3S4B0
import Round2mRow3S4B1
import Round2mRow3S5B0
import Round2mRow3S5B1
import Round2mRow3S6B0
import Round2mRow3S6B1
import Round2mRow3S7B0
import Round2mRow3S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 3 :=
  ⟨Seg3.cStart,
   Seg3.vStart,
   Seg3.idStart,
   Seg3.cLink,
   Seg3.vLink,
   Seg3.dLink,
   Seg3.cReport,
   Seg3.dReport,
   Seg3.cInlet,
   Seg3.cTube,
   Seg3.cEnd,
   Seg3.inlet_state,
   Seg3.inlet_columns,
   Seg3.strict,
   Seg3.end_state,
   Seg3.end_columns⟩

theorem arc3 : centerAt (index18 3) ∧ derivativeAt (index18 3) := by
  constructor
  · apply center_of_checks 3 area
    · intro s; fin_cases s
      · exact center3_0_0
      · exact center3_1_0
      · exact center3_2_0
      · exact center3_3_0
      · exact center3_4_0
      · exact center3_5_0
      · exact center3_6_0
      · exact center3_7_0
    · intro s; fin_cases s
      · exact center3_0_1
      · exact center3_1_1
      · exact center3_2_1
      · exact center3_3_1
      · exact center3_4_1
      · exact center3_5_1
      · exact center3_6_1
      · exact center3_7_1
  · apply derivative_of_checks 3 area
    · intro s; fin_cases s
      · exact variation3_0_0
      · exact variation3_1_0
      · exact variation3_2_0
      · exact variation3_3_0
      · exact variation3_4_0
      · exact variation3_5_0
      · exact variation3_6_0
      · exact variation3_7_0
    · intro s; fin_cases s
      · exact variation3_0_1
      · exact variation3_1_1
      · exact variation3_2_1
      · exact variation3_3_1
      · exact variation3_4_1
      · exact variation3_5_1
      · exact variation3_6_1
      · exact variation3_7_1

#print axioms arc3
end HopfSpec.Round2mCertified
