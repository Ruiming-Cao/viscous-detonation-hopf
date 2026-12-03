import Round2uBatch0090P0
import Round2uBatch0090P1
import Round2uBatch0090P2
import Round2uBatch0090P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0090S0N1536 : Budget r0090Packed 90 r0090Den 0 1536 4363 := @join r0090Packed 90 r0090Den 0 768 768 2077 2286 r0090Part0 r0090Part1
private theorem r0090S1536N1172 : Budget r0090Packed 90 r0090Den 1536 1172 2448 := @join r0090Packed 90 r0090Den 1536 768 404 2423 25 r0090Part2 r0090Part3
private theorem r0090S0N2708 : Budget r0090Packed 90 r0090Den 0 2708 6811 := @join r0090Packed 90 r0090Den 0 1536 1172 4363 2448 r0090S0N1536 r0090S1536N1172
theorem r0090 : (∑ j : Row, |coeff 90 j|) ≤ 8/10^11 :=
  close_row 90 (p:=r0090Packed) (d:=r0090Den) (b:=6811) r0090Bits r0090Scale (by decide) r0090S0N2708
#print axioms r0090
end HopfSpec.MixedReport.FrozenRows.RowBatch
