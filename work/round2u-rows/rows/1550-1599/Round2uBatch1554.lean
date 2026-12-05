import Round2uBatch1554P0
import Round2uBatch1554P1
import Round2uBatch1554P2
import Round2uBatch1554P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1554S0N1536 : Budget r1554Packed 1554 r1554Den 0 1536 97 := @join r1554Packed 1554 r1554Den 0 768 768 48 49 r1554Part0 r1554Part1
private theorem r1554S1536N1172 : Budget r1554Packed 1554 r1554Den 1536 1172 2391 := @join r1554Packed 1554 r1554Den 1536 768 404 2365 26 r1554Part2 r1554Part3
private theorem r1554S0N2708 : Budget r1554Packed 1554 r1554Den 0 2708 2488 := @join r1554Packed 1554 r1554Den 0 1536 1172 97 2391 r1554S0N1536 r1554S1536N1172
theorem r1554 : (∑ j : Row, |coeff 1554 j|) ≤ 8/10^11 :=
  close_row 1554 (p:=r1554Packed) (d:=r1554Den) (b:=2488) r1554Bits r1554Scale (by decide) r1554S0N2708
#print axioms r1554
end HopfSpec.MixedReport.FrozenRows.RowBatch
