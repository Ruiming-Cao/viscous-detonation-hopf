import Round2uBatch0684P0
import Round2uBatch0684P1
import Round2uBatch0684P2
import Round2uBatch0684P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0684S0N1536 : Budget r0684Packed 684 r0684Den 0 1536 674 := @join r0684Packed 684 r0684Den 0 768 768 106 568 r0684Part0 r0684Part1
private theorem r0684S1536N1172 : Budget r0684Packed 684 r0684Den 1536 1172 594 := @join r0684Packed 684 r0684Den 1536 768 404 569 25 r0684Part2 r0684Part3
private theorem r0684S0N2708 : Budget r0684Packed 684 r0684Den 0 2708 1268 := @join r0684Packed 684 r0684Den 0 1536 1172 674 594 r0684S0N1536 r0684S1536N1172
theorem r0684 : (∑ j : Row, |coeff 684 j|) ≤ 8/10^11 :=
  close_row 684 (p:=r0684Packed) (d:=r0684Den) (b:=1268) r0684Bits r0684Scale (by decide) r0684S0N2708
#print axioms r0684
end HopfSpec.MixedReport.FrozenRows.RowBatch
