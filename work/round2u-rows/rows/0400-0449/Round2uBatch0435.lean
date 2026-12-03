import Round2uBatch0435P0
import Round2uBatch0435P1
import Round2uBatch0435P2
import Round2uBatch0435P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0435S0N1536 : Budget r0435Packed 435 r0435Den 0 1536 1143 := @join r0435Packed 435 r0435Den 0 768 768 393 750 r0435Part0 r0435Part1
private theorem r0435S1536N1172 : Budget r0435Packed 435 r0435Den 1536 1172 780 := @join r0435Packed 435 r0435Den 1536 768 404 755 25 r0435Part2 r0435Part3
private theorem r0435S0N2708 : Budget r0435Packed 435 r0435Den 0 2708 1923 := @join r0435Packed 435 r0435Den 0 1536 1172 1143 780 r0435S0N1536 r0435S1536N1172
theorem r0435 : (∑ j : Row, |coeff 435 j|) ≤ 8/10^11 :=
  close_row 435 (p:=r0435Packed) (d:=r0435Den) (b:=1923) r0435Bits r0435Scale (by decide) r0435S0N2708
#print axioms r0435
end HopfSpec.MixedReport.FrozenRows.RowBatch
