import Round2uBatch0751P0
import Round2uBatch0751P1
import Round2uBatch0751P2
import Round2uBatch0751P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0751S0N1536 : Budget r0751Packed 751 r0751Den 0 1536 884 := @join r0751Packed 751 r0751Den 0 768 768 105 779 r0751Part0 r0751Part1
private theorem r0751S1536N1172 : Budget r0751Packed 751 r0751Den 1536 1172 755 := @join r0751Packed 751 r0751Den 1536 768 404 730 25 r0751Part2 r0751Part3
private theorem r0751S0N2708 : Budget r0751Packed 751 r0751Den 0 2708 1639 := @join r0751Packed 751 r0751Den 0 1536 1172 884 755 r0751S0N1536 r0751S1536N1172
theorem r0751 : (∑ j : Row, |coeff 751 j|) ≤ 8/10^11 :=
  close_row 751 (p:=r0751Packed) (d:=r0751Den) (b:=1639) r0751Bits r0751Scale (by decide) r0751S0N2708
#print axioms r0751
end HopfSpec.MixedReport.FrozenRows.RowBatch
