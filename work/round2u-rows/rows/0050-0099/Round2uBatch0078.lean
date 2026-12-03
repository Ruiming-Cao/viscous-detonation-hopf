import Round2uBatch0078P0
import Round2uBatch0078P1
import Round2uBatch0078P2
import Round2uBatch0078P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0078S0N1536 : Budget r0078Packed 78 r0078Den 0 1536 4319 := @join r0078Packed 78 r0078Den 0 768 768 2122 2197 r0078Part0 r0078Part1
private theorem r0078S1536N1172 : Budget r0078Packed 78 r0078Den 1536 1172 2375 := @join r0078Packed 78 r0078Den 1536 768 404 2349 26 r0078Part2 r0078Part3
private theorem r0078S0N2708 : Budget r0078Packed 78 r0078Den 0 2708 6694 := @join r0078Packed 78 r0078Den 0 1536 1172 4319 2375 r0078S0N1536 r0078S1536N1172
theorem r0078 : (∑ j : Row, |coeff 78 j|) ≤ 8/10^11 :=
  close_row 78 (p:=r0078Packed) (d:=r0078Den) (b:=6694) r0078Bits r0078Scale (by decide) r0078S0N2708
#print axioms r0078
end HopfSpec.MixedReport.FrozenRows.RowBatch
