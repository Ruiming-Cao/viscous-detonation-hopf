import Round2uBatch1083P0
import Round2uBatch1083P1
import Round2uBatch1083P2
import Round2uBatch1083P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1083S0N1536 : Budget r1083Packed 1083 r1083Den 0 1536 581 := @join r1083Packed 1083 r1083Den 0 768 768 48 533 r1083Part0 r1083Part1
private theorem r1083S1536N1172 : Budget r1083Packed 1083 r1083Den 1536 1172 829 := @join r1083Packed 1083 r1083Den 1536 768 404 804 25 r1083Part2 r1083Part3
private theorem r1083S0N2708 : Budget r1083Packed 1083 r1083Den 0 2708 1410 := @join r1083Packed 1083 r1083Den 0 1536 1172 581 829 r1083S0N1536 r1083S1536N1172
theorem r1083 : (∑ j : Row, |coeff 1083 j|) ≤ 8/10^11 :=
  close_row 1083 (p:=r1083Packed) (d:=r1083Den) (b:=1410) r1083Bits r1083Scale (by decide) r1083S0N2708
#print axioms r1083
end HopfSpec.MixedReport.FrozenRows.RowBatch
