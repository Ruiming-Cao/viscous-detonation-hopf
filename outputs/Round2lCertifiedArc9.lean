import Round2lCompose
import Round2lSeg9Bounds
import Round2lSeg9Links
import Round2lRow9S0B0
import Round2lRow9S0B1
import Round2lRow9S1B0
import Round2lRow9S1B1
import Round2lRow9S2B0
import Round2lRow9S2B1
import Round2lRow9S3B0
import Round2lRow9S3B1
import Round2lRow9S4B0
import Round2lRow9S4B1
import Round2lRow9S5B0
import Round2lRow9S5B1
import Round2lRow9S6B0
import Round2lRow9S6B1
import Round2lRow9S7B0
import Round2lRow9S7B1

namespace HopfSpec.Round2lCertified
open Round2lArc MixedReport

private theorem area : Geometry 9 :=
  ⟨Seg9.cStart,
   Seg9.vStart,
   Seg9.idStart,
   Seg9.cLink,
   Seg9.vLink,
   Seg9.dLink,
   Seg9.cReport,
   Seg9.dReport,
   Seg9.cInlet,
   Seg9.cTube,
   Seg9.cEnd,
   Seg9.inlet_state,
   Seg9.inlet_columns,
   Seg9.strict,
   Seg9.end_state,
   Seg9.end_columns⟩

theorem arc9 : centerAt (index12 9) ∧ derivativeAt (index12 9) := by
  constructor
  · apply center_of_checks 9 area
    · intro s; fin_cases s
      · exact center9_0_0
      · exact center9_1_0
      · exact center9_2_0
      · exact center9_3_0
      · exact center9_4_0
      · exact center9_5_0
      · exact center9_6_0
      · exact center9_7_0
    · intro s; fin_cases s
      · exact center9_0_1
      · exact center9_1_1
      · exact center9_2_1
      · exact center9_3_1
      · exact center9_4_1
      · exact center9_5_1
      · exact center9_6_1
      · exact center9_7_1
  · apply derivative_of_checks 9 area
    · intro s; fin_cases s
      · exact variation9_0_0
      · exact variation9_1_0
      · exact variation9_2_0
      · exact variation9_3_0
      · exact variation9_4_0
      · exact variation9_5_0
      · exact variation9_6_0
      · exact variation9_7_0
    · intro s; fin_cases s
      · exact variation9_0_1
      · exact variation9_1_1
      · exact variation9_2_1
      · exact variation9_3_1
      · exact variation9_4_1
      · exact variation9_5_1
      · exact variation9_6_1
      · exact variation9_7_1

#print axioms arc9
end HopfSpec.Round2lCertified
