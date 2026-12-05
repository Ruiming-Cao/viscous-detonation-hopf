import Round2uBatch1458P0
import Round2uBatch1458P1
import Round2uBatch1458P2
import Round2uBatch1458P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1458S0N1536 : Budget r1458Packed 1458 r1458Den 0 1536 365 := @join r1458Packed 1458 r1458Den 0 768 768 48 317 r1458Part0 r1458Part1
private theorem r1458S1536N1172 : Budget r1458Packed 1458 r1458Den 1536 1172 2298 := @join r1458Packed 1458 r1458Den 1536 768 404 2272 26 r1458Part2 r1458Part3
private theorem r1458S0N2708 : Budget r1458Packed 1458 r1458Den 0 2708 2663 := @join r1458Packed 1458 r1458Den 0 1536 1172 365 2298 r1458S0N1536 r1458S1536N1172
theorem r1458 : (∑ j : Row, |coeff 1458 j|) ≤ 8/10^11 :=
  close_row 1458 (p:=r1458Packed) (d:=r1458Den) (b:=2663) r1458Bits r1458Scale (by decide) r1458S0N2708
#print axioms r1458
end HopfSpec.MixedReport.FrozenRows.RowBatch
