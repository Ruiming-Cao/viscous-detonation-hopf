import Round2uBatch1559P0
import Round2uBatch1559P1
import Round2uBatch1559P2
import Round2uBatch1559P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1559S0N1536 : Budget r1559Packed 1559 r1559Den 0 1536 97 := @join r1559Packed 1559 r1559Den 0 768 768 48 49 r1559Part0 r1559Part1
private theorem r1559S1536N1172 : Budget r1559Packed 1559 r1559Den 1536 1172 811 := @join r1559Packed 1559 r1559Den 1536 768 404 786 25 r1559Part2 r1559Part3
private theorem r1559S0N2708 : Budget r1559Packed 1559 r1559Den 0 2708 908 := @join r1559Packed 1559 r1559Den 0 1536 1172 97 811 r1559S0N1536 r1559S1536N1172
theorem r1559 : (∑ j : Row, |coeff 1559 j|) ≤ 8/10^11 :=
  close_row 1559 (p:=r1559Packed) (d:=r1559Den) (b:=908) r1559Bits r1559Scale (by decide) r1559S0N2708
#print axioms r1559
end HopfSpec.MixedReport.FrozenRows.RowBatch
