import Round2mCompose
import Round2mSeg12Bounds
import Round2mSeg12Links
import Round2mRow12S0B0
import Round2mRow12S0B1
import Round2mRow12S1B0
import Round2mRow12S1B1
import Round2mRow12S2B0
import Round2mRow12S2B1
import Round2mRow12S3B0
import Round2mRow12S3B1
import Round2mRow12S4B0
import Round2mRow12S4B1
import Round2mRow12S5B0
import Round2mRow12S5B1
import Round2mRow12S6B0
import Round2mRow12S6B1
import Round2mRow12S7B0
import Round2mRow12S7B1

namespace HopfSpec.Round2mCertified
open Round2mArc MixedReport

private theorem area : Geometry 12 :=
  ⟨Seg12.cStart,
   Seg12.vStart,
   Seg12.idStart,
   Seg12.cLink,
   Seg12.vLink,
   Seg12.dLink,
   Seg12.cReport,
   Seg12.dReport,
   Seg12.cInlet,
   Seg12.cTube,
   Seg12.cEnd,
   Seg12.inlet_state,
   Seg12.inlet_columns,
   Seg12.strict,
   Seg12.end_state,
   Seg12.end_columns⟩

theorem arc12 : centerAt (index18 12) ∧ derivativeAt (index18 12) := by
  constructor
  · apply center_of_checks 12 area
    · intro s; fin_cases s
      · exact center12_0_0
      · exact center12_1_0
      · exact center12_2_0
      · exact center12_3_0
      · exact center12_4_0
      · exact center12_5_0
      · exact center12_6_0
      · exact center12_7_0
    · intro s; fin_cases s
      · exact center12_0_1
      · exact center12_1_1
      · exact center12_2_1
      · exact center12_3_1
      · exact center12_4_1
      · exact center12_5_1
      · exact center12_6_1
      · exact center12_7_1
  · apply derivative_of_checks 12 area
    · intro s; fin_cases s
      · exact variation12_0_0
      · exact variation12_1_0
      · exact variation12_2_0
      · exact variation12_3_0
      · exact variation12_4_0
      · exact variation12_5_0
      · exact variation12_6_0
      · exact variation12_7_0
    · intro s; fin_cases s
      · exact variation12_0_1
      · exact variation12_1_1
      · exact variation12_2_1
      · exact variation12_3_1
      · exact variation12_4_1
      · exact variation12_5_1
      · exact variation12_6_1
      · exact variation12_7_1

#print axioms arc12
end HopfSpec.Round2mCertified
