import Round2uBatch2520P0
import Round2uBatch2520P1
import Round2uBatch2520P2
import Round2uBatch2520P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2520S0N1536 : Budget r2520Packed 2520 r2520Den 0 1536 96 := @join r2520Packed 2520 r2520Den 0 768 768 48 48 r2520Part0 r2520Part1
private theorem r2520S1536N1172 : Budget r2520Packed 2520 r2520Den 1536 1172 1140 := @join r2520Packed 2520 r2520Den 1536 768 404 48 1092 r2520Part2 r2520Part3
private theorem r2520S0N2708 : Budget r2520Packed 2520 r2520Den 0 2708 1236 := @join r2520Packed 2520 r2520Den 0 1536 1172 96 1140 r2520S0N1536 r2520S1536N1172
theorem r2520 : (∑ j : Row, |coeff 2520 j|) ≤ 8/10^11 :=
  close_row 2520 (p:=r2520Packed) (d:=r2520Den) (b:=1236) r2520Bits r2520Scale (by decide) r2520S0N2708
#print axioms r2520
end HopfSpec.MixedReport.FrozenRows.RowBatch
