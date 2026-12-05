import Round2uBatch1526P0
import Round2uBatch1526P1
import Round2uBatch1526P2
import Round2uBatch1526P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1526S0N1536 : Budget r1526Packed 1526 r1526Den 0 1536 139 := @join r1526Packed 1526 r1526Den 0 768 768 48 91 r1526Part0 r1526Part1
private theorem r1526S1536N1172 : Budget r1526Packed 1526 r1526Den 1536 1172 2369 := @join r1526Packed 1526 r1526Den 1536 768 404 2344 25 r1526Part2 r1526Part3
private theorem r1526S0N2708 : Budget r1526Packed 1526 r1526Den 0 2708 2508 := @join r1526Packed 1526 r1526Den 0 1536 1172 139 2369 r1526S0N1536 r1526S1536N1172
theorem r1526 : (∑ j : Row, |coeff 1526 j|) ≤ 8/10^11 :=
  close_row 1526 (p:=r1526Packed) (d:=r1526Den) (b:=2508) r1526Bits r1526Scale (by decide) r1526S0N2708
#print axioms r1526
end HopfSpec.MixedReport.FrozenRows.RowBatch
