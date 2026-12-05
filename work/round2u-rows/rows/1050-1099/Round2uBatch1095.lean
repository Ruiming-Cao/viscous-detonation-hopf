import Round2uBatch1095P0
import Round2uBatch1095P1
import Round2uBatch1095P2
import Round2uBatch1095P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1095S0N1536 : Budget r1095Packed 1095 r1095Den 0 1536 554 := @join r1095Packed 1095 r1095Den 0 768 768 48 506 r1095Part0 r1095Part1
private theorem r1095S1536N1172 : Budget r1095Packed 1095 r1095Den 1536 1172 776 := @join r1095Packed 1095 r1095Den 1536 768 404 751 25 r1095Part2 r1095Part3
private theorem r1095S0N2708 : Budget r1095Packed 1095 r1095Den 0 2708 1330 := @join r1095Packed 1095 r1095Den 0 1536 1172 554 776 r1095S0N1536 r1095S1536N1172
theorem r1095 : (∑ j : Row, |coeff 1095 j|) ≤ 8/10^11 :=
  close_row 1095 (p:=r1095Packed) (d:=r1095Den) (b:=1330) r1095Bits r1095Scale (by decide) r1095S0N2708
#print axioms r1095
end HopfSpec.MixedReport.FrozenRows.RowBatch
