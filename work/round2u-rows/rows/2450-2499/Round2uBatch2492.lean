import Round2uBatch2492P0
import Round2uBatch2492P1
import Round2uBatch2492P2
import Round2uBatch2492P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2492S0N1536 : Budget r2492Packed 2492 r2492Den 0 1536 96 := @join r2492Packed 2492 r2492Den 0 768 768 48 48 r2492Part0 r2492Part1
private theorem r2492S1536N1172 : Budget r2492Packed 2492 r2492Den 1536 1172 1240 := @join r2492Packed 2492 r2492Den 1536 768 404 48 1192 r2492Part2 r2492Part3
private theorem r2492S0N2708 : Budget r2492Packed 2492 r2492Den 0 2708 1336 := @join r2492Packed 2492 r2492Den 0 1536 1172 96 1240 r2492S0N1536 r2492S1536N1172
theorem r2492 : (∑ j : Row, |coeff 2492 j|) ≤ 8/10^11 :=
  close_row 2492 (p:=r2492Packed) (d:=r2492Den) (b:=1336) r2492Bits r2492Scale (by decide) r2492S0N2708
#print axioms r2492
end HopfSpec.MixedReport.FrozenRows.RowBatch
