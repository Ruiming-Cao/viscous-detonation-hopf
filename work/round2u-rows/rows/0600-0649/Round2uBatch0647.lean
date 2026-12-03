import Round2uBatch0647P0
import Round2uBatch0647P1
import Round2uBatch0647P2
import Round2uBatch0647P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0647S0N1536 : Budget r0647Packed 647 r0647Den 0 1536 973 := @join r0647Packed 647 r0647Den 0 768 768 200 773 r0647Part0 r0647Part1
private theorem r0647S1536N1172 : Budget r0647Packed 647 r0647Den 1536 1172 771 := @join r0647Packed 647 r0647Den 1536 768 404 746 25 r0647Part2 r0647Part3
private theorem r0647S0N2708 : Budget r0647Packed 647 r0647Den 0 2708 1744 := @join r0647Packed 647 r0647Den 0 1536 1172 973 771 r0647S0N1536 r0647S1536N1172
theorem r0647 : (∑ j : Row, |coeff 647 j|) ≤ 8/10^11 :=
  close_row 647 (p:=r0647Packed) (d:=r0647Den) (b:=1744) r0647Bits r0647Scale (by decide) r0647S0N2708
#print axioms r0647
end HopfSpec.MixedReport.FrozenRows.RowBatch
