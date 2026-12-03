import Round2mCompose
import Round2mSeg6Bounds
import Round2mSeg6Links
import Round2mRow6S0B0
import Round2mRow6S0B1
import Round2mRow6S1B0
import Round2mRow6S1B1
import Round2mRow6S2B0
import Round2mRow6S2B1
import Round2mRow6S3B0
import Round2mRow6S3B1
import Round2mRow6S4B0
import Round2mRow6S4B1
import Round2mRow6S5B0
import Round2mRow6S5B1
import Round2mRow6S6B0
import Round2mRow6S6B1
import Round2mRow6S7B0
import Round2mRow6S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 6 :=
  ⟨Seg6.cStart,
   Seg6.vStart,
   Seg6.idStart,
   Seg6.cLink,
   Seg6.vLink,
   Seg6.dLink,
   Seg6.cReport,
   Seg6.dReport,
   Seg6.cInlet,
   Seg6.cTube,
   Seg6.cEnd,
   Seg6.inlet_state,
   Seg6.inlet_columns,
   Seg6.strict,
   Seg6.end_state,
   Seg6.end_columns⟩

theorem arc6 : centerAt (index18 6) ∧ derivativeAt (index18 6) := by
  constructor
  · apply center_of_checks 6 area
    · intro s; fin_cases s
      · exact center6_0_0
      · exact center6_1_0
      · exact center6_2_0
      · exact center6_3_0
      · exact center6_4_0
      · exact center6_5_0
      · exact center6_6_0
      · exact center6_7_0
    · intro s; fin_cases s
      · exact center6_0_1
      · exact center6_1_1
      · exact center6_2_1
      · exact center6_3_1
      · exact center6_4_1
      · exact center6_5_1
      · exact center6_6_1
      · exact center6_7_1
  · apply derivative_of_checks 6 area
    · intro s; fin_cases s
      · exact variation6_0_0
      · exact variation6_1_0
      · exact variation6_2_0
      · exact variation6_3_0
      · exact variation6_4_0
      · exact variation6_5_0
      · exact variation6_6_0
      · exact variation6_7_0
    · intro s; fin_cases s
      · exact variation6_0_1
      · exact variation6_1_1
      · exact variation6_2_1
      · exact variation6_3_1
      · exact variation6_4_1
      · exact variation6_5_1
      · exact variation6_6_1
      · exact variation6_7_1

#print axioms arc6
end HopfSpec.Round2mCertified
