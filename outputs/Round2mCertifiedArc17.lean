import Round2mCompose
import Round2mSeg17Bounds
import Round2mSeg17Links
import Round2mRow17S0B0
import Round2mRow17S0B1
import Round2mRow17S1B0
import Round2mRow17S1B1
import Round2mRow17S2B0
import Round2mRow17S2B1
import Round2mRow17S3B0
import Round2mRow17S3B1
import Round2mRow17S4B0
import Round2mRow17S4B1
import Round2mRow17S5B0
import Round2mRow17S5B1
import Round2mRow17S6B0
import Round2mRow17S6B1
import Round2mRow17S7B0
import Round2mRow17S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 17 :=
  ⟨Seg17.cStart,
   Seg17.vStart,
   Seg17.idStart,
   Seg17.cLink,
   Seg17.vLink,
   Seg17.dLink,
   Seg17.cReport,
   Seg17.dReport,
   Seg17.cInlet,
   Seg17.cTube,
   Seg17.cEnd,
   Seg17.inlet_state,
   Seg17.inlet_columns,
   Seg17.strict,
   Seg17.end_state,
   Seg17.end_columns⟩

theorem arc17 : centerAt (index18 17) ∧ derivativeAt (index18 17) := by
  constructor
  · apply center_of_checks 17 area
    · intro s; fin_cases s
      · exact center17_0_0
      · exact center17_1_0
      · exact center17_2_0
      · exact center17_3_0
      · exact center17_4_0
      · exact center17_5_0
      · exact center17_6_0
      · exact center17_7_0
    · intro s; fin_cases s
      · exact center17_0_1
      · exact center17_1_1
      · exact center17_2_1
      · exact center17_3_1
      · exact center17_4_1
      · exact center17_5_1
      · exact center17_6_1
      · exact center17_7_1
  · apply derivative_of_checks 17 area
    · intro s; fin_cases s
      · exact variation17_0_0
      · exact variation17_1_0
      · exact variation17_2_0
      · exact variation17_3_0
      · exact variation17_4_0
      · exact variation17_5_0
      · exact variation17_6_0
      · exact variation17_7_0
    · intro s; fin_cases s
      · exact variation17_0_1
      · exact variation17_1_1
      · exact variation17_2_1
      · exact variation17_3_1
      · exact variation17_4_1
      · exact variation17_5_1
      · exact variation17_6_1
      · exact variation17_7_1

#print axioms arc17
end HopfSpec.Round2mCertified
