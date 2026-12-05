import Round2uBatch2095P0
import Round2uBatch2095P1
import Round2uBatch2095P2
import Round2uBatch2095P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2095S0N1536 : Budget r2095Packed 2095 r2095Den 0 1536 96 := @join r2095Packed 2095 r2095Den 0 768 768 48 48 r2095Part0 r2095Part1
private theorem r2095S1536N1172 : Budget r2095Packed 2095 r2095Den 1536 1172 259 := @join r2095Packed 2095 r2095Den 1536 768 404 234 25 r2095Part2 r2095Part3
private theorem r2095S0N2708 : Budget r2095Packed 2095 r2095Den 0 2708 355 := @join r2095Packed 2095 r2095Den 0 1536 1172 96 259 r2095S0N1536 r2095S1536N1172
theorem r2095 : (∑ j : Row, |coeff 2095 j|) ≤ 8/10^11 :=
  close_row 2095 (p:=r2095Packed) (d:=r2095Den) (b:=355) r2095Bits r2095Scale (by decide) r2095S0N2708
#print axioms r2095
end HopfSpec.MixedReport.FrozenRows.RowBatch
