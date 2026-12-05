import Round2uWorstRow
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch
theorem r2706 : (∑ j : Row, |coeff 2706 j|) ≤ 8/10^11 :=
  RowKernel.sum2706_bounds.2.le.trans (by norm_num)
end HopfSpec.MixedReport.FrozenRows.RowBatch
