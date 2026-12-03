import Round2uBatch0023P0
import Round2uBatch0023P1
import Round2uBatch0023P2
import Round2uBatch0023P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0023S0N1536 : Budget r0023Packed 23 r0023Den 0 1536 1495 := @join r0023Packed 23 r0023Den 0 768 768 751 744 r0023Part0 r0023Part1
private theorem r0023S1536N1172 : Budget r0023Packed 23 r0023Den 1536 1172 789 := @join r0023Packed 23 r0023Den 1536 768 404 764 25 r0023Part2 r0023Part3
private theorem r0023S0N2708 : Budget r0023Packed 23 r0023Den 0 2708 2284 := @join r0023Packed 23 r0023Den 0 1536 1172 1495 789 r0023S0N1536 r0023S1536N1172
theorem r0023 : (∑ j : Row, |coeff 23 j|) ≤ 8/10^11 :=
  close_row 23 (p:=r0023Packed) (d:=r0023Den) (b:=2284) r0023Bits r0023Scale (by decide) r0023S0N2708
#print axioms r0023
end HopfSpec.MixedReport.FrozenRows.RowBatch
