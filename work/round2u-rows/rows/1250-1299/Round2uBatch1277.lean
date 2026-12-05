import Round2uBatch1277P0
import Round2uBatch1277P1
import Round2uBatch1277P2
import Round2uBatch1277P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1277S0N1536 : Budget r1277Packed 1277 r1277Den 0 1536 638 := @join r1277Packed 1277 r1277Den 0 768 768 48 590 r1277Part0 r1277Part1
private theorem r1277S1536N1172 : Budget r1277Packed 1277 r1277Den 1536 1172 1439 := @join r1277Packed 1277 r1277Den 1536 768 404 1414 25 r1277Part2 r1277Part3
private theorem r1277S0N2708 : Budget r1277Packed 1277 r1277Den 0 2708 2077 := @join r1277Packed 1277 r1277Den 0 1536 1172 638 1439 r1277S0N1536 r1277S1536N1172
theorem r1277 : (∑ j : Row, |coeff 1277 j|) ≤ 8/10^11 :=
  close_row 1277 (p:=r1277Packed) (d:=r1277Den) (b:=2077) r1277Bits r1277Scale (by decide) r1277S0N2708
#print axioms r1277
end HopfSpec.MixedReport.FrozenRows.RowBatch
