import Round2uBatch0776P0
import Round2uBatch0776P1
import Round2uBatch0776P2
import Round2uBatch0776P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0776S0N1536 : Budget r0776Packed 776 r0776Den 0 1536 610 := @join r0776Packed 776 r0776Den 0 768 768 48 562 r0776Part0 r0776Part1
private theorem r0776S1536N1172 : Budget r0776Packed 776 r0776Den 1536 1172 641 := @join r0776Packed 776 r0776Den 1536 768 404 616 25 r0776Part2 r0776Part3
private theorem r0776S0N2708 : Budget r0776Packed 776 r0776Den 0 2708 1251 := @join r0776Packed 776 r0776Den 0 1536 1172 610 641 r0776S0N1536 r0776S1536N1172
theorem r0776 : (∑ j : Row, |coeff 776 j|) ≤ 8/10^11 :=
  close_row 776 (p:=r0776Packed) (d:=r0776Den) (b:=1251) r0776Bits r0776Scale (by decide) r0776S0N2708
#print axioms r0776
end HopfSpec.MixedReport.FrozenRows.RowBatch
