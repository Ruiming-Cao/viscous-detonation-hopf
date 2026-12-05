import Round2uBatch2554P0
import Round2uBatch2554P1
import Round2uBatch2554P2
import Round2uBatch2554P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2554S0N1536 : Budget r2554Packed 2554 r2554Den 0 1536 96 := @join r2554Packed 2554 r2554Den 0 768 768 48 48 r2554Part0 r2554Part1
private theorem r2554S1536N1172 : Budget r2554Packed 2554 r2554Den 1536 1172 5390 := @join r2554Packed 2554 r2554Den 1536 768 404 48 5342 r2554Part2 r2554Part3
private theorem r2554S0N2708 : Budget r2554Packed 2554 r2554Den 0 2708 5486 := @join r2554Packed 2554 r2554Den 0 1536 1172 96 5390 r2554S0N1536 r2554S1536N1172
theorem r2554 : (∑ j : Row, |coeff 2554 j|) ≤ 8/10^11 :=
  close_row 2554 (p:=r2554Packed) (d:=r2554Den) (b:=5486) r2554Bits r2554Scale (by decide) r2554S0N2708
#print axioms r2554
end HopfSpec.MixedReport.FrozenRows.RowBatch
