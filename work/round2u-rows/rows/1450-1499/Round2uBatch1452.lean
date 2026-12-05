import Round2uBatch1452P0
import Round2uBatch1452P1
import Round2uBatch1452P2
import Round2uBatch1452P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1452S0N1536 : Budget r1452Packed 1452 r1452Den 0 1536 166 := @join r1452Packed 1452 r1452Den 0 768 768 48 118 r1452Part0 r1452Part1
private theorem r1452S1536N1172 : Budget r1452Packed 1452 r1452Den 1536 1172 580 := @join r1452Packed 1452 r1452Den 1536 768 404 555 25 r1452Part2 r1452Part3
private theorem r1452S0N2708 : Budget r1452Packed 1452 r1452Den 0 2708 746 := @join r1452Packed 1452 r1452Den 0 1536 1172 166 580 r1452S0N1536 r1452S1536N1172
theorem r1452 : (∑ j : Row, |coeff 1452 j|) ≤ 8/10^11 :=
  close_row 1452 (p:=r1452Packed) (d:=r1452Den) (b:=746) r1452Bits r1452Scale (by decide) r1452S0N2708
#print axioms r1452
end HopfSpec.MixedReport.FrozenRows.RowBatch
