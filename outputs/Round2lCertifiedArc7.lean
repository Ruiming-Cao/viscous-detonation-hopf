import Round2lCompose
import Round2lSeg7Bounds
import Round2lSeg7Links
import Round2lRow7S0B0
import Round2lRow7S0B1
import Round2lRow7S1B0
import Round2lRow7S1B1
import Round2lRow7S2B0
import Round2lRow7S2B1
import Round2lRow7S3B0
import Round2lRow7S3B1
import Round2lRow7S4B0
import Round2lRow7S4B1
import Round2lRow7S5B0
import Round2lRow7S5B1
import Round2lRow7S6B0
import Round2lRow7S6B1
import Round2lRow7S7B0
import Round2lRow7S7B1

namespace HopfSpec.Round2lCertified
open Round2lArc MixedReport

private theorem area : Geometry 7 :=
  ⟨Seg7.cStart,
   Seg7.vStart,
   Seg7.idStart,
   Seg7.cLink,
   Seg7.vLink,
   Seg7.dLink,
   Seg7.cReport,
   Seg7.dReport,
   Seg7.cInlet,
   Seg7.cTube,
   Seg7.cEnd,
   Seg7.inlet_state,
   Seg7.inlet_columns,
   Seg7.strict,
   Seg7.end_state,
   Seg7.end_columns⟩

theorem arc7 : centerAt (index12 7) ∧ derivativeAt (index12 7) := by
  constructor
  · apply center_of_checks 7 area
    · intro s; fin_cases s
      · exact center7_0_0
      · exact center7_1_0
      · exact center7_2_0
      · exact center7_3_0
      · exact center7_4_0
      · exact center7_5_0
      · exact center7_6_0
      · exact center7_7_0
    · intro s; fin_cases s
      · exact center7_0_1
      · exact center7_1_1
      · exact center7_2_1
      · exact center7_3_1
      · exact center7_4_1
      · exact center7_5_1
      · exact center7_6_1
      · exact center7_7_1
  · apply derivative_of_checks 7 area
    · intro s; fin_cases s
      · exact variation7_0_0
      · exact variation7_1_0
      · exact variation7_2_0
      · exact variation7_3_0
      · exact variation7_4_0
      · exact variation7_5_0
      · exact variation7_6_0
      · exact variation7_7_0
    · intro s; fin_cases s
      · exact variation7_0_1
      · exact variation7_1_1
      · exact variation7_2_1
      · exact variation7_3_1
      · exact variation7_4_1
      · exact variation7_5_1
      · exact variation7_6_1
      · exact variation7_7_1

#print axioms arc7
end HopfSpec.Round2lCertified
