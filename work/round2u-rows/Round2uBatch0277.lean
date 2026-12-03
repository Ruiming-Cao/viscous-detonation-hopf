import Round2uBatch0277P0
import Round2uBatch0277P1
import Round2uBatch0277P2
import Round2uBatch0277P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0277S0N1536 : Budget r0277Packed 277 r0277Den 0 1536 2182 := @join r0277Packed 277 r0277Den 0 768 768 839 1343 r0277Part0 r0277Part1
private theorem r0277S1536N1172 : Budget r0277Packed 277 r0277Den 1536 1172 1363 := @join r0277Packed 277 r0277Den 1536 768 404 1338 25 r0277Part2 r0277Part3
private theorem r0277S0N2708 : Budget r0277Packed 277 r0277Den 0 2708 3545 := @join r0277Packed 277 r0277Den 0 1536 1172 2182 1363 r0277S0N1536 r0277S1536N1172
theorem r0277 : (∑ j : Row, |coeff 277 j|) ≤ 8/10^11 :=
  close_row 277 (p:=r0277Packed) (d:=r0277Den) (b:=3545) r0277Bits r0277Scale (by decide) r0277S0N2708
#print axioms r0277
end HopfSpec.MixedReport.FrozenRows.RowBatch
