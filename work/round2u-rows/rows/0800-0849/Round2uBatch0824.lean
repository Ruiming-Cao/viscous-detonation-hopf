import Round2uBatch0824P0
import Round2uBatch0824P1
import Round2uBatch0824P2
import Round2uBatch0824P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0824S0N1536 : Budget r0824Packed 824 r0824Den 0 1536 597 := @join r0824Packed 824 r0824Den 0 768 768 48 549 r0824Part0 r0824Part1
private theorem r0824S1536N1172 : Budget r0824Packed 824 r0824Den 1536 1172 639 := @join r0824Packed 824 r0824Den 1536 768 404 614 25 r0824Part2 r0824Part3
private theorem r0824S0N2708 : Budget r0824Packed 824 r0824Den 0 2708 1236 := @join r0824Packed 824 r0824Den 0 1536 1172 597 639 r0824S0N1536 r0824S1536N1172
theorem r0824 : (∑ j : Row, |coeff 824 j|) ≤ 8/10^11 :=
  close_row 824 (p:=r0824Packed) (d:=r0824Den) (b:=1236) r0824Bits r0824Scale (by decide) r0824S0N2708
#print axioms r0824
end HopfSpec.MixedReport.FrozenRows.RowBatch
