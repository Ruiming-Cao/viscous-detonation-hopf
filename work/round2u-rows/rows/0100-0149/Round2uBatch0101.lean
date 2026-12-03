import Round2uBatch0101P0
import Round2uBatch0101P1
import Round2uBatch0101P2
import Round2uBatch0101P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0101S0N1536 : Budget r0101Packed 101 r0101Den 0 1536 2410 := @join r0101Packed 101 r0101Den 0 768 768 1112 1298 r0101Part0 r0101Part1
private theorem r0101S1536N1172 : Budget r0101Packed 101 r0101Den 1536 1172 1367 := @join r0101Packed 101 r0101Den 1536 768 404 1342 25 r0101Part2 r0101Part3
private theorem r0101S0N2708 : Budget r0101Packed 101 r0101Den 0 2708 3777 := @join r0101Packed 101 r0101Den 0 1536 1172 2410 1367 r0101S0N1536 r0101S1536N1172
theorem r0101 : (∑ j : Row, |coeff 101 j|) ≤ 8/10^11 :=
  close_row 101 (p:=r0101Packed) (d:=r0101Den) (b:=3777) r0101Bits r0101Scale (by decide) r0101S0N2708
#print axioms r0101
end HopfSpec.MixedReport.FrozenRows.RowBatch
