import Round2uBatch0811P0
import Round2uBatch0811P1
import Round2uBatch0811P2
import Round2uBatch0811P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0811S0N1536 : Budget r0811Packed 811 r0811Den 0 1536 823 := @join r0811Packed 811 r0811Den 0 768 768 48 775 r0811Part0 r0811Part1
private theorem r0811S1536N1172 : Budget r0811Packed 811 r0811Den 1536 1172 831 := @join r0811Packed 811 r0811Den 1536 768 404 806 25 r0811Part2 r0811Part3
private theorem r0811S0N2708 : Budget r0811Packed 811 r0811Den 0 2708 1654 := @join r0811Packed 811 r0811Den 0 1536 1172 823 831 r0811S0N1536 r0811S1536N1172
theorem r0811 : (∑ j : Row, |coeff 811 j|) ≤ 8/10^11 :=
  close_row 811 (p:=r0811Packed) (d:=r0811Den) (b:=1654) r0811Bits r0811Scale (by decide) r0811S0N2708
#print axioms r0811
end HopfSpec.MixedReport.FrozenRows.RowBatch
