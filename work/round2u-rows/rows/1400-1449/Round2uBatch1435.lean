import Round2uBatch1435P0
import Round2uBatch1435P1
import Round2uBatch1435P2
import Round2uBatch1435P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1435S0N1536 : Budget r1435Packed 1435 r1435Den 0 1536 240 := @join r1435Packed 1435 r1435Den 0 768 768 48 192 r1435Part0 r1435Part1
private theorem r1435S1536N1172 : Budget r1435Packed 1435 r1435Den 1536 1172 782 := @join r1435Packed 1435 r1435Den 1536 768 404 757 25 r1435Part2 r1435Part3
private theorem r1435S0N2708 : Budget r1435Packed 1435 r1435Den 0 2708 1022 := @join r1435Packed 1435 r1435Den 0 1536 1172 240 782 r1435S0N1536 r1435S1536N1172
theorem r1435 : (∑ j : Row, |coeff 1435 j|) ≤ 8/10^11 :=
  close_row 1435 (p:=r1435Packed) (d:=r1435Den) (b:=1022) r1435Bits r1435Scale (by decide) r1435S0N2708
#print axioms r1435
end HopfSpec.MixedReport.FrozenRows.RowBatch
