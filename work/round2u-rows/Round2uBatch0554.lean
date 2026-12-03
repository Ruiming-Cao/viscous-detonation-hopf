import Round2uBatch0554P0
import Round2uBatch0554P1
import Round2uBatch0554P2
import Round2uBatch0554P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0554S0N1536 : Budget r0554Packed 554 r0554Den 0 1536 3038 := @join r0554Packed 554 r0554Den 0 768 768 703 2335 r0554Part0 r0554Part1
private theorem r0554S1536N1172 : Budget r0554Packed 554 r0554Den 1536 1172 2438 := @join r0554Packed 554 r0554Den 1536 768 404 2413 25 r0554Part2 r0554Part3
private theorem r0554S0N2708 : Budget r0554Packed 554 r0554Den 0 2708 5476 := @join r0554Packed 554 r0554Den 0 1536 1172 3038 2438 r0554S0N1536 r0554S1536N1172
theorem r0554 : (∑ j : Row, |coeff 554 j|) ≤ 8/10^11 :=
  close_row 554 (p:=r0554Packed) (d:=r0554Den) (b:=5476) r0554Bits r0554Scale (by decide) r0554S0N2708
#print axioms r0554
end HopfSpec.MixedReport.FrozenRows.RowBatch
