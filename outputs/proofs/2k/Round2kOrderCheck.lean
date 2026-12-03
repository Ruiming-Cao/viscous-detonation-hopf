import Round2iMixedCaps
import Round2jCoverage

namespace HopfSpec.Round2kCertified

/-- Decimal endpoints printed for coordinate 0 of row 468 in
work/round2i-lower-budget/c-8x14.txt, converted exactly to rationals. -/
def order14First : ℚ × ℚ :=
  (-2449635441660944805107695937844641545284654490597/250000000000000000000000000000000000000000000000000000000000000000000000,
    3129258820658622596404913433848593564699265105851/5000000000000000000000000000000000000000000000000000000000000000000000000)

set_option maxRecDepth 32768
set_option maxHeartbeats 0

/-- The saved lower-order candidate interval crosses both selected report endpoints.
This is a failure of interval containment, independent of where the exact jump lies. -/
theorem order14_report_mismatch :
    let i := MixedReport.batchIndex 4 (by decide) (0:Fin 7)
    order14First.1+2/10^25 < MixedReport.central i 0 false ∧
      MixedReport.central i 0 true+2/10^25 < order14First.2 := by
  decide +kernel

#print axioms order14_report_mismatch
end HopfSpec.Round2kCertified

