import Round2uBatch0611P0
import Round2uBatch0611P1
import Round2uBatch0611P2
import Round2uBatch0611P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0611S0N1536 : Budget r0611Packed 611 r0611Den 0 1536 1005 := @join r0611Packed 611 r0611Den 0 768 768 225 780 r0611Part0 r0611Part1
private theorem r0611S1536N1172 : Budget r0611Packed 611 r0611Den 1536 1172 802 := @join r0611Packed 611 r0611Den 1536 768 404 777 25 r0611Part2 r0611Part3
private theorem r0611S0N2708 : Budget r0611Packed 611 r0611Den 0 2708 1807 := @join r0611Packed 611 r0611Den 0 1536 1172 1005 802 r0611S0N1536 r0611S1536N1172
theorem r0611 : (∑ j : Row, |coeff 611 j|) ≤ 8/10^11 :=
  close_row 611 (p:=r0611Packed) (d:=r0611Den) (b:=1807) r0611Bits r0611Scale (by decide) r0611S0N2708
#print axioms r0611
end HopfSpec.MixedReport.FrozenRows.RowBatch
