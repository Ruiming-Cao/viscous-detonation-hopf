import Round2uBatch0349P0
import Round2uBatch0349P1
import Round2uBatch0349P2
import Round2uBatch0349P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0349S0N1536 : Budget r0349Packed 349 r0349Den 0 1536 2122 := @join r0349Packed 349 r0349Den 0 768 768 726 1396 r0349Part0 r0349Part1
private theorem r0349S1536N1172 : Budget r0349Packed 349 r0349Den 1536 1172 1331 := @join r0349Packed 349 r0349Den 1536 768 404 1306 25 r0349Part2 r0349Part3
private theorem r0349S0N2708 : Budget r0349Packed 349 r0349Den 0 2708 3453 := @join r0349Packed 349 r0349Den 0 1536 1172 2122 1331 r0349S0N1536 r0349S1536N1172
theorem r0349 : (∑ j : Row, |coeff 349 j|) ≤ 8/10^11 :=
  close_row 349 (p:=r0349Packed) (d:=r0349Den) (b:=3453) r0349Bits r0349Scale (by decide) r0349S0N2708
#print axioms r0349
end HopfSpec.MixedReport.FrozenRows.RowBatch
