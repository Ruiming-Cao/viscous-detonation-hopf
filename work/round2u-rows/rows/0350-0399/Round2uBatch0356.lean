import Round2uBatch0356P0
import Round2uBatch0356P1
import Round2uBatch0356P2
import Round2uBatch0356P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0356S0N1536 : Budget r0356Packed 356 r0356Den 0 1536 886 := @join r0356Packed 356 r0356Den 0 768 768 318 568 r0356Part0 r0356Part1
private theorem r0356S1536N1172 : Budget r0356Packed 356 r0356Den 1536 1172 636 := @join r0356Packed 356 r0356Den 1536 768 404 611 25 r0356Part2 r0356Part3
private theorem r0356S0N2708 : Budget r0356Packed 356 r0356Den 0 2708 1522 := @join r0356Packed 356 r0356Den 0 1536 1172 886 636 r0356S0N1536 r0356S1536N1172
theorem r0356 : (∑ j : Row, |coeff 356 j|) ≤ 8/10^11 :=
  close_row 356 (p:=r0356Packed) (d:=r0356Den) (b:=1522) r0356Bits r0356Scale (by decide) r0356S0N2708
#print axioms r0356
end HopfSpec.MixedReport.FrozenRows.RowBatch
