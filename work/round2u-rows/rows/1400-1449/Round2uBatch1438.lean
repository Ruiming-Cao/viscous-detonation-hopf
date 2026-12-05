import Round2uBatch1438P0
import Round2uBatch1438P1
import Round2uBatch1438P2
import Round2uBatch1438P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1438S0N1536 : Budget r1438Packed 1438 r1438Den 0 1536 474 := @join r1438Packed 1438 r1438Den 0 768 768 48 426 r1438Part0 r1438Part1
private theorem r1438S1536N1172 : Budget r1438Packed 1438 r1438Den 1536 1172 2477 := @join r1438Packed 1438 r1438Den 1536 768 404 2451 26 r1438Part2 r1438Part3
private theorem r1438S0N2708 : Budget r1438Packed 1438 r1438Den 0 2708 2951 := @join r1438Packed 1438 r1438Den 0 1536 1172 474 2477 r1438S0N1536 r1438S1536N1172
theorem r1438 : (∑ j : Row, |coeff 1438 j|) ≤ 8/10^11 :=
  close_row 1438 (p:=r1438Packed) (d:=r1438Den) (b:=2951) r1438Bits r1438Scale (by decide) r1438S0N2708
#print axioms r1438
end HopfSpec.MixedReport.FrozenRows.RowBatch
