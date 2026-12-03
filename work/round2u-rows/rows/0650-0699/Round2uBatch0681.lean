import Round2uBatch0681P0
import Round2uBatch0681P1
import Round2uBatch0681P2
import Round2uBatch0681P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0681S0N1536 : Budget r0681Packed 681 r0681Den 0 1536 1592 := @join r0681Packed 681 r0681Den 0 768 768 213 1379 r0681Part0 r0681Part1
private theorem r0681S1536N1172 : Budget r0681Packed 681 r0681Den 1536 1172 1395 := @join r0681Packed 681 r0681Den 1536 768 404 1370 25 r0681Part2 r0681Part3
private theorem r0681S0N2708 : Budget r0681Packed 681 r0681Den 0 2708 2987 := @join r0681Packed 681 r0681Den 0 1536 1172 1592 1395 r0681S0N1536 r0681S1536N1172
theorem r0681 : (∑ j : Row, |coeff 681 j|) ≤ 8/10^11 :=
  close_row 681 (p:=r0681Packed) (d:=r0681Den) (b:=2987) r0681Bits r0681Scale (by decide) r0681S0N2708
#print axioms r0681
end HopfSpec.MixedReport.FrozenRows.RowBatch
