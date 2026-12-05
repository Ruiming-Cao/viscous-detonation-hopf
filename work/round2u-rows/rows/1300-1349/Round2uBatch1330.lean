import Round2uBatch1330P0
import Round2uBatch1330P1
import Round2uBatch1330P2
import Round2uBatch1330P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1330S0N1536 : Budget r1330Packed 1330 r1330Den 0 1536 855 := @join r1330Packed 1330 r1330Den 0 768 768 48 807 r1330Part0 r1330Part1
private theorem r1330S1536N1172 : Budget r1330Packed 1330 r1330Den 1536 1172 2338 := @join r1330Packed 1330 r1330Den 1536 768 404 2312 26 r1330Part2 r1330Part3
private theorem r1330S0N2708 : Budget r1330Packed 1330 r1330Den 0 2708 3193 := @join r1330Packed 1330 r1330Den 0 1536 1172 855 2338 r1330S0N1536 r1330S1536N1172
theorem r1330 : (∑ j : Row, |coeff 1330 j|) ≤ 8/10^11 :=
  close_row 1330 (p:=r1330Packed) (d:=r1330Den) (b:=3193) r1330Bits r1330Scale (by decide) r1330S0N2708
#print axioms r1330
end HopfSpec.MixedReport.FrozenRows.RowBatch
