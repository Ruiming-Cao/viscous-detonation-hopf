import Round2uBatch1568P0
import Round2uBatch1568P1
import Round2uBatch1568P2
import Round2uBatch1568P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1568S0N1536 : Budget r1568Packed 1568 r1568Den 0 1536 96 := @join r1568Packed 1568 r1568Den 0 768 768 48 48 r1568Part0 r1568Part1
private theorem r1568S1536N1172 : Budget r1568Packed 1568 r1568Den 1536 1172 581 := @join r1568Packed 1568 r1568Den 1536 768 404 556 25 r1568Part2 r1568Part3
private theorem r1568S0N2708 : Budget r1568Packed 1568 r1568Den 0 2708 677 := @join r1568Packed 1568 r1568Den 0 1536 1172 96 581 r1568S0N1536 r1568S1536N1172
theorem r1568 : (∑ j : Row, |coeff 1568 j|) ≤ 8/10^11 :=
  close_row 1568 (p:=r1568Packed) (d:=r1568Den) (b:=677) r1568Bits r1568Scale (by decide) r1568S0N2708
#print axioms r1568
end HopfSpec.MixedReport.FrozenRows.RowBatch
