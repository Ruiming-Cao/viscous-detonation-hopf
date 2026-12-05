import Round2uBatch1101P0
import Round2uBatch1101P1
import Round2uBatch1101P2
import Round2uBatch1101P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1101S0N1536 : Budget r1101Packed 1101 r1101Den 0 1536 885 := @join r1101Packed 1101 r1101Den 0 768 768 48 837 r1101Part0 r1101Part1
private theorem r1101S1536N1172 : Budget r1101Packed 1101 r1101Den 1536 1172 1356 := @join r1101Packed 1101 r1101Den 1536 768 404 1331 25 r1101Part2 r1101Part3
private theorem r1101S0N2708 : Budget r1101Packed 1101 r1101Den 0 2708 2241 := @join r1101Packed 1101 r1101Den 0 1536 1172 885 1356 r1101S0N1536 r1101S1536N1172
theorem r1101 : (∑ j : Row, |coeff 1101 j|) ≤ 8/10^11 :=
  close_row 1101 (p:=r1101Packed) (d:=r1101Den) (b:=2241) r1101Bits r1101Scale (by decide) r1101S0N2708
#print axioms r1101
end HopfSpec.MixedReport.FrozenRows.RowBatch
