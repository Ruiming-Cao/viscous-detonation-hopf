import Round2uBatch1492P0
import Round2uBatch1492P1
import Round2uBatch1492P2
import Round2uBatch1492P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1492S0N1536 : Budget r1492Packed 1492 r1492Den 0 1536 128 := @join r1492Packed 1492 r1492Den 0 768 768 48 80 r1492Part0 r1492Part1
private theorem r1492S1536N1172 : Budget r1492Packed 1492 r1492Den 1536 1172 617 := @join r1492Packed 1492 r1492Den 1536 768 404 592 25 r1492Part2 r1492Part3
private theorem r1492S0N2708 : Budget r1492Packed 1492 r1492Den 0 2708 745 := @join r1492Packed 1492 r1492Den 0 1536 1172 128 617 r1492S0N1536 r1492S1536N1172
theorem r1492 : (∑ j : Row, |coeff 1492 j|) ≤ 8/10^11 :=
  close_row 1492 (p:=r1492Packed) (d:=r1492Den) (b:=745) r1492Bits r1492Scale (by decide) r1492S0N2708
#print axioms r1492
end HopfSpec.MixedReport.FrozenRows.RowBatch
