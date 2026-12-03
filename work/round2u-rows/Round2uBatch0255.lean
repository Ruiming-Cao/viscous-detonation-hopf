import Round2uBatch0255P0
import Round2uBatch0255P1
import Round2uBatch0255P2
import Round2uBatch0255P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0255S0N1536 : Budget r0255Packed 255 r0255Den 0 1536 1303 := @join r0255Packed 255 r0255Den 0 768 768 546 757 r0255Part0 r0255Part1
private theorem r0255S1536N1172 : Budget r0255Packed 255 r0255Den 1536 1172 804 := @join r0255Packed 255 r0255Den 1536 768 404 779 25 r0255Part2 r0255Part3
private theorem r0255S0N2708 : Budget r0255Packed 255 r0255Den 0 2708 2107 := @join r0255Packed 255 r0255Den 0 1536 1172 1303 804 r0255S0N1536 r0255S1536N1172
theorem r0255 : (∑ j : Row, |coeff 255 j|) ≤ 8/10^11 :=
  close_row 255 (p:=r0255Packed) (d:=r0255Den) (b:=2107) r0255Bits r0255Scale (by decide) r0255S0N2708
#print axioms r0255
end HopfSpec.MixedReport.FrozenRows.RowBatch
