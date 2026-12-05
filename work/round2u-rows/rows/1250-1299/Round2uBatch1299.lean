import Round2uBatch1299P0
import Round2uBatch1299P1
import Round2uBatch1299P2
import Round2uBatch1299P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1299S0N1536 : Budget r1299Packed 1299 r1299Den 0 1536 402 := @join r1299Packed 1299 r1299Den 0 768 768 48 354 r1299Part0 r1299Part1
private theorem r1299S1536N1172 : Budget r1299Packed 1299 r1299Den 1536 1172 822 := @join r1299Packed 1299 r1299Den 1536 768 404 797 25 r1299Part2 r1299Part3
private theorem r1299S0N2708 : Budget r1299Packed 1299 r1299Den 0 2708 1224 := @join r1299Packed 1299 r1299Den 0 1536 1172 402 822 r1299S0N1536 r1299S1536N1172
theorem r1299 : (∑ j : Row, |coeff 1299 j|) ≤ 8/10^11 :=
  close_row 1299 (p:=r1299Packed) (d:=r1299Den) (b:=1224) r1299Bits r1299Scale (by decide) r1299S0N2708
#print axioms r1299
end HopfSpec.MixedReport.FrozenRows.RowBatch
