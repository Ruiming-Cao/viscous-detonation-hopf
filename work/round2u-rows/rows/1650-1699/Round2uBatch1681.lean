import Round2uBatch1681P0
import Round2uBatch1681P1
import Round2uBatch1681P2
import Round2uBatch1681P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1681S0N1536 : Budget r1681Packed 1681 r1681Den 0 1536 96 := @join r1681Packed 1681 r1681Den 0 768 768 48 48 r1681Part0 r1681Part1
private theorem r1681S1536N1172 : Budget r1681Packed 1681 r1681Den 1536 1172 1010 := @join r1681Packed 1681 r1681Den 1536 768 404 985 25 r1681Part2 r1681Part3
private theorem r1681S0N2708 : Budget r1681Packed 1681 r1681Den 0 2708 1106 := @join r1681Packed 1681 r1681Den 0 1536 1172 96 1010 r1681S0N1536 r1681S1536N1172
theorem r1681 : (∑ j : Row, |coeff 1681 j|) ≤ 8/10^11 :=
  close_row 1681 (p:=r1681Packed) (d:=r1681Den) (b:=1106) r1681Bits r1681Scale (by decide) r1681S0N2708
#print axioms r1681
end HopfSpec.MixedReport.FrozenRows.RowBatch
