import Round2uFrozenCoeff

namespace HopfSpec.MixedReport.FrozenRows

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem stress_column :
    coeff 2706 2703 =
      -(191647028810817933237796612402161:ℚ)/4311201781279077299018894837181318378291200 := by
  decide +kernel

theorem required_precision :
    (44:ℚ)/10^12 < |coeff 2706 2703| ∧ |coeff 2706 2703| < (45:ℚ)/10^12 := by
  rw [stress_column]
  decide +kernel

#print axioms stress_column
#print axioms required_precision
end HopfSpec.MixedReport.FrozenRows
