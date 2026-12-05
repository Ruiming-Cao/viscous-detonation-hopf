import Round2uBatch1534P0
import Round2uBatch1534P1
import Round2uBatch1534P2
import Round2uBatch1534P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1534S0N1536 : Budget r1534Packed 1534 r1534Den 0 1536 121 := @join r1534Packed 1534 r1534Den 0 768 768 48 73 r1534Part0 r1534Part1
private theorem r1534S1536N1172 : Budget r1534Packed 1534 r1534Den 1536 1172 2256 := @join r1534Packed 1534 r1534Den 1536 768 404 2231 25 r1534Part2 r1534Part3
private theorem r1534S0N2708 : Budget r1534Packed 1534 r1534Den 0 2708 2377 := @join r1534Packed 1534 r1534Den 0 1536 1172 121 2256 r1534S0N1536 r1534S1536N1172
theorem r1534 : (∑ j : Row, |coeff 1534 j|) ≤ 8/10^11 :=
  close_row 1534 (p:=r1534Packed) (d:=r1534Den) (b:=2377) r1534Bits r1534Scale (by decide) r1534S0N2708
#print axioms r1534
end HopfSpec.MixedReport.FrozenRows.RowBatch
