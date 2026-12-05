import Round2uBatch1097P0
import Round2uBatch1097P1
import Round2uBatch1097P2
import Round2uBatch1097P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1097S0N1536 : Budget r1097Packed 1097 r1097Den 0 1536 926 := @join r1097Packed 1097 r1097Den 0 768 768 48 878 r1097Part0 r1097Part1
private theorem r1097S1536N1172 : Budget r1097Packed 1097 r1097Den 1536 1172 1366 := @join r1097Packed 1097 r1097Den 1536 768 404 1341 25 r1097Part2 r1097Part3
private theorem r1097S0N2708 : Budget r1097Packed 1097 r1097Den 0 2708 2292 := @join r1097Packed 1097 r1097Den 0 1536 1172 926 1366 r1097S0N1536 r1097S1536N1172
theorem r1097 : (∑ j : Row, |coeff 1097 j|) ≤ 8/10^11 :=
  close_row 1097 (p:=r1097Packed) (d:=r1097Den) (b:=2292) r1097Bits r1097Scale (by decide) r1097S0N2708
#print axioms r1097
end HopfSpec.MixedReport.FrozenRows.RowBatch
