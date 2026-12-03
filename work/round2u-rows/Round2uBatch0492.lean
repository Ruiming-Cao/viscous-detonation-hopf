import Round2uBatch0492P0
import Round2uBatch0492P1
import Round2uBatch0492P2
import Round2uBatch0492P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0492S0N1536 : Budget r0492Packed 492 r0492Den 0 1536 780 := @join r0492Packed 492 r0492Den 0 768 768 233 547 r0492Part0 r0492Part1
private theorem r0492S1536N1172 : Budget r0492Packed 492 r0492Den 1536 1172 655 := @join r0492Packed 492 r0492Den 1536 768 404 630 25 r0492Part2 r0492Part3
private theorem r0492S0N2708 : Budget r0492Packed 492 r0492Den 0 2708 1435 := @join r0492Packed 492 r0492Den 0 1536 1172 780 655 r0492S0N1536 r0492S1536N1172
theorem r0492 : (∑ j : Row, |coeff 492 j|) ≤ 8/10^11 :=
  close_row 492 (p:=r0492Packed) (d:=r0492Den) (b:=1435) r0492Bits r0492Scale (by decide) r0492S0N2708
#print axioms r0492
end HopfSpec.MixedReport.FrozenRows.RowBatch
