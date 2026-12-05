import Round2uBatch1255P0
import Round2uBatch1255P1
import Round2uBatch1255P2
import Round2uBatch1255P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1255S0N1536 : Budget r1255Packed 1255 r1255Den 0 1536 389 := @join r1255Packed 1255 r1255Den 0 768 768 48 341 r1255Part0 r1255Part1
private theorem r1255S1536N1172 : Budget r1255Packed 1255 r1255Den 1536 1172 801 := @join r1255Packed 1255 r1255Den 1536 768 404 776 25 r1255Part2 r1255Part3
private theorem r1255S0N2708 : Budget r1255Packed 1255 r1255Den 0 2708 1190 := @join r1255Packed 1255 r1255Den 0 1536 1172 389 801 r1255S0N1536 r1255S1536N1172
theorem r1255 : (∑ j : Row, |coeff 1255 j|) ≤ 8/10^11 :=
  close_row 1255 (p:=r1255Packed) (d:=r1255Den) (b:=1190) r1255Bits r1255Scale (by decide) r1255S0N2708
#print axioms r1255
end HopfSpec.MixedReport.FrozenRows.RowBatch
