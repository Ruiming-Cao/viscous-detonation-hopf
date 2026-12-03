import Round2uFrozenCoeff
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows
open LeftArc.WeightedBatch
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem worst_row : (∑ j : Row, |coeff 2706 j|) ≤ 8/10^11 := by decide +kernel
#print axioms worst_row
end HopfSpec.MixedReport.FrozenRows
