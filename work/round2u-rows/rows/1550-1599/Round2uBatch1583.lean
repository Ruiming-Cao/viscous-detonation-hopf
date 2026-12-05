import Round2uBatch1583P0
import Round2uBatch1583P1
import Round2uBatch1583P2
import Round2uBatch1583P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1583S0N1536 : Budget r1583Packed 1583 r1583Den 0 1536 96 := @join r1583Packed 1583 r1583Den 0 768 768 48 48 r1583Part0 r1583Part1
private theorem r1583S1536N1172 : Budget r1583Packed 1583 r1583Den 1536 1172 738 := @join r1583Packed 1583 r1583Den 1536 768 404 713 25 r1583Part2 r1583Part3
private theorem r1583S0N2708 : Budget r1583Packed 1583 r1583Den 0 2708 834 := @join r1583Packed 1583 r1583Den 0 1536 1172 96 738 r1583S0N1536 r1583S1536N1172
theorem r1583 : (∑ j : Row, |coeff 1583 j|) ≤ 8/10^11 :=
  close_row 1583 (p:=r1583Packed) (d:=r1583Den) (b:=834) r1583Bits r1583Scale (by decide) r1583S0N2708
#print axioms r1583
end HopfSpec.MixedReport.FrozenRows.RowBatch
