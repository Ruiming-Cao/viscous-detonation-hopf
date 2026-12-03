import Round2uBatch0095P0
import Round2uBatch0095P1
import Round2uBatch0095P2
import Round2uBatch0095P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0095S0N1536 : Budget r0095Packed 95 r0095Den 0 1536 1441 := @join r0095Packed 95 r0095Den 0 768 768 681 760 r0095Part0 r0095Part1
private theorem r0095S1536N1172 : Budget r0095Packed 95 r0095Den 1536 1172 804 := @join r0095Packed 95 r0095Den 1536 768 404 779 25 r0095Part2 r0095Part3
private theorem r0095S0N2708 : Budget r0095Packed 95 r0095Den 0 2708 2245 := @join r0095Packed 95 r0095Den 0 1536 1172 1441 804 r0095S0N1536 r0095S1536N1172
theorem r0095 : (∑ j : Row, |coeff 95 j|) ≤ 8/10^11 :=
  close_row 95 (p:=r0095Packed) (d:=r0095Den) (b:=2245) r0095Bits r0095Scale (by decide) r0095S0N2708
#print axioms r0095
end HopfSpec.MixedReport.FrozenRows.RowBatch
