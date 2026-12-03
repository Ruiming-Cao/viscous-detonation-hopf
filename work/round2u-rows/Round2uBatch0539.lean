import Round2uBatch0539P0
import Round2uBatch0539P1
import Round2uBatch0539P2
import Round2uBatch0539P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0539S0N1536 : Budget r0539Packed 539 r0539Den 0 1536 1092 := @join r0539Packed 539 r0539Den 0 768 768 290 802 r0539Part0 r0539Part1
private theorem r0539S1536N1172 : Budget r0539Packed 539 r0539Den 1536 1172 804 := @join r0539Packed 539 r0539Den 1536 768 404 779 25 r0539Part2 r0539Part3
private theorem r0539S0N2708 : Budget r0539Packed 539 r0539Den 0 2708 1896 := @join r0539Packed 539 r0539Den 0 1536 1172 1092 804 r0539S0N1536 r0539S1536N1172
theorem r0539 : (∑ j : Row, |coeff 539 j|) ≤ 8/10^11 :=
  close_row 539 (p:=r0539Packed) (d:=r0539Den) (b:=1896) r0539Bits r0539Scale (by decide) r0539S0N2708
#print axioms r0539
end HopfSpec.MixedReport.FrozenRows.RowBatch
