import Round2uBatch1734P0
import Round2uBatch1734P1
import Round2uBatch1734P2
import Round2uBatch1734P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1734S0N1536 : Budget r1734Packed 1734 r1734Den 0 1536 96 := @join r1734Packed 1734 r1734Den 0 768 768 48 48 r1734Part0 r1734Part1
private theorem r1734S1536N1172 : Budget r1734Packed 1734 r1734Den 1536 1172 1738 := @join r1734Packed 1734 r1734Den 1536 768 404 1712 26 r1734Part2 r1734Part3
private theorem r1734S0N2708 : Budget r1734Packed 1734 r1734Den 0 2708 1834 := @join r1734Packed 1734 r1734Den 0 1536 1172 96 1738 r1734S0N1536 r1734S1536N1172
theorem r1734 : (∑ j : Row, |coeff 1734 j|) ≤ 8/10^11 :=
  close_row 1734 (p:=r1734Packed) (d:=r1734Den) (b:=1834) r1734Bits r1734Scale (by decide) r1734S0N2708
#print axioms r1734
end HopfSpec.MixedReport.FrozenRows.RowBatch
