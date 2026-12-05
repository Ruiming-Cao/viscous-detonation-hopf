import Round2uBatch1527P0
import Round2uBatch1527P1
import Round2uBatch1527P2
import Round2uBatch1527P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1527S0N1536 : Budget r1527Packed 1527 r1527Den 0 1536 161 := @join r1527Packed 1527 r1527Den 0 768 768 48 113 r1527Part0 r1527Part1
private theorem r1527S1536N1172 : Budget r1527Packed 1527 r1527Den 1536 1172 780 := @join r1527Packed 1527 r1527Den 1536 768 404 755 25 r1527Part2 r1527Part3
private theorem r1527S0N2708 : Budget r1527Packed 1527 r1527Den 0 2708 941 := @join r1527Packed 1527 r1527Den 0 1536 1172 161 780 r1527S0N1536 r1527S1536N1172
theorem r1527 : (∑ j : Row, |coeff 1527 j|) ≤ 8/10^11 :=
  close_row 1527 (p:=r1527Packed) (d:=r1527Den) (b:=941) r1527Bits r1527Scale (by decide) r1527S0N2708
#print axioms r1527
end HopfSpec.MixedReport.FrozenRows.RowBatch
