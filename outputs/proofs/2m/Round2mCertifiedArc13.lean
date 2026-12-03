import Round2mCompose
import Round2mSeg13Bounds
import Round2mSeg13Links
import Round2mRow13S0B0
import Round2mRow13S0B1
import Round2mRow13S1B0
import Round2mRow13S1B1
import Round2mRow13S2B0
import Round2mRow13S2B1
import Round2mRow13S3B0
import Round2mRow13S3B1
import Round2mRow13S4B0
import Round2mRow13S4B1
import Round2mRow13S5B0
import Round2mRow13S5B1
import Round2mRow13S6B0
import Round2mRow13S6B1
import Round2mRow13S7B0
import Round2mRow13S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 13 :=
  ⟨Seg13.cStart,
   Seg13.vStart,
   Seg13.idStart,
   Seg13.cLink,
   Seg13.vLink,
   Seg13.dLink,
   Seg13.cReport,
   Seg13.dReport,
   Seg13.cInlet,
   Seg13.cTube,
   Seg13.cEnd,
   Seg13.inlet_state,
   Seg13.inlet_columns,
   Seg13.strict,
   Seg13.end_state,
   Seg13.end_columns⟩

theorem arc13 : centerAt (index18 13) ∧ derivativeAt (index18 13) := by
  constructor
  · apply center_of_checks 13 area
    · intro s; fin_cases s
      · exact center13_0_0
      · exact center13_1_0
      · exact center13_2_0
      · exact center13_3_0
      · exact center13_4_0
      · exact center13_5_0
      · exact center13_6_0
      · exact center13_7_0
    · intro s; fin_cases s
      · exact center13_0_1
      · exact center13_1_1
      · exact center13_2_1
      · exact center13_3_1
      · exact center13_4_1
      · exact center13_5_1
      · exact center13_6_1
      · exact center13_7_1
  · apply derivative_of_checks 13 area
    · intro s; fin_cases s
      · exact variation13_0_0
      · exact variation13_1_0
      · exact variation13_2_0
      · exact variation13_3_0
      · exact variation13_4_0
      · exact variation13_5_0
      · exact variation13_6_0
      · exact variation13_7_0
    · intro s; fin_cases s
      · exact variation13_0_1
      · exact variation13_1_1
      · exact variation13_2_1
      · exact variation13_3_1
      · exact variation13_4_1
      · exact variation13_5_1
      · exact variation13_6_1
      · exact variation13_7_1

#print axioms arc13
end HopfSpec.Round2mCertified
