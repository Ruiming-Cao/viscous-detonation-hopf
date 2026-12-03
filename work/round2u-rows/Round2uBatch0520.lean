import Round2uBatch0520P0
import Round2uBatch0520P1
import Round2uBatch0520P2
import Round2uBatch0520P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0520S0N1536 : Budget r0520Packed 520 r0520Den 0 1536 749 := @join r0520Packed 520 r0520Den 0 768 768 212 537 r0520Part0 r0520Part1
private theorem r0520S1536N1172 : Budget r0520Packed 520 r0520Den 1536 1172 645 := @join r0520Packed 520 r0520Den 1536 768 404 620 25 r0520Part2 r0520Part3
private theorem r0520S0N2708 : Budget r0520Packed 520 r0520Den 0 2708 1394 := @join r0520Packed 520 r0520Den 0 1536 1172 749 645 r0520S0N1536 r0520S1536N1172
theorem r0520 : (∑ j : Row, |coeff 520 j|) ≤ 8/10^11 :=
  close_row 520 (p:=r0520Packed) (d:=r0520Den) (b:=1394) r0520Bits r0520Scale (by decide) r0520S0N2708
#print axioms r0520
end HopfSpec.MixedReport.FrozenRows.RowBatch
