import Round2uBatch1236P0
import Round2uBatch1236P1
import Round2uBatch1236P2
import Round2uBatch1236P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1236S0N1536 : Budget r1236Packed 1236 r1236Den 0 1536 330 := @join r1236Packed 1236 r1236Den 0 768 768 48 282 r1236Part0 r1236Part1
private theorem r1236S1536N1172 : Budget r1236Packed 1236 r1236Den 1536 1172 639 := @join r1236Packed 1236 r1236Den 1536 768 404 614 25 r1236Part2 r1236Part3
private theorem r1236S0N2708 : Budget r1236Packed 1236 r1236Den 0 2708 969 := @join r1236Packed 1236 r1236Den 0 1536 1172 330 639 r1236S0N1536 r1236S1536N1172
theorem r1236 : (∑ j : Row, |coeff 1236 j|) ≤ 8/10^11 :=
  close_row 1236 (p:=r1236Packed) (d:=r1236Den) (b:=969) r1236Bits r1236Scale (by decide) r1236S0N2708
#print axioms r1236
end HopfSpec.MixedReport.FrozenRows.RowBatch
