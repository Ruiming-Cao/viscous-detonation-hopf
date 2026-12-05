import Round2uBatch1671P0
import Round2uBatch1671P1
import Round2uBatch1671P2
import Round2uBatch1671P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1671S0N1536 : Budget r1671Packed 1671 r1671Den 0 1536 96 := @join r1671Packed 1671 r1671Den 0 768 768 48 48 r1671Part0 r1671Part1
private theorem r1671S1536N1172 : Budget r1671Packed 1671 r1671Den 1536 1172 668 := @join r1671Packed 1671 r1671Den 1536 768 404 643 25 r1671Part2 r1671Part3
private theorem r1671S0N2708 : Budget r1671Packed 1671 r1671Den 0 2708 764 := @join r1671Packed 1671 r1671Den 0 1536 1172 96 668 r1671S0N1536 r1671S1536N1172
theorem r1671 : (∑ j : Row, |coeff 1671 j|) ≤ 8/10^11 :=
  close_row 1671 (p:=r1671Packed) (d:=r1671Den) (b:=764) r1671Bits r1671Scale (by decide) r1671S0N2708
#print axioms r1671
end HopfSpec.MixedReport.FrozenRows.RowBatch
