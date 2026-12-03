import Round2uBatch0634P0
import Round2uBatch0634P1
import Round2uBatch0634P2
import Round2uBatch0634P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0634S0N1536 : Budget r0634Packed 634 r0634Den 0 1536 2783 := @join r0634Packed 634 r0634Den 0 768 768 473 2310 r0634Part0 r0634Part1
private theorem r0634S1536N1172 : Budget r0634Packed 634 r0634Den 1536 1172 2265 := @join r0634Packed 634 r0634Den 1536 768 404 2240 25 r0634Part2 r0634Part3
private theorem r0634S0N2708 : Budget r0634Packed 634 r0634Den 0 2708 5048 := @join r0634Packed 634 r0634Den 0 1536 1172 2783 2265 r0634S0N1536 r0634S1536N1172
theorem r0634 : (∑ j : Row, |coeff 634 j|) ≤ 8/10^11 :=
  close_row 634 (p:=r0634Packed) (d:=r0634Den) (b:=5048) r0634Bits r0634Scale (by decide) r0634S0N2708
#print axioms r0634
end HopfSpec.MixedReport.FrozenRows.RowBatch
