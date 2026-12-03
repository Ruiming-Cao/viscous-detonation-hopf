import Round2uBatch0089P0
import Round2uBatch0089P1
import Round2uBatch0089P2
import Round2uBatch0089P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0089S0N1536 : Budget r0089Packed 89 r0089Den 0 1536 2523 := @join r0089Packed 89 r0089Den 0 768 768 1130 1393 r0089Part0 r0089Part1
private theorem r0089S1536N1172 : Budget r0089Packed 89 r0089Den 1536 1172 1383 := @join r0089Packed 89 r0089Den 1536 768 404 1358 25 r0089Part2 r0089Part3
private theorem r0089S0N2708 : Budget r0089Packed 89 r0089Den 0 2708 3906 := @join r0089Packed 89 r0089Den 0 1536 1172 2523 1383 r0089S0N1536 r0089S1536N1172
theorem r0089 : (∑ j : Row, |coeff 89 j|) ≤ 8/10^11 :=
  close_row 89 (p:=r0089Packed) (d:=r0089Den) (b:=3906) r0089Bits r0089Scale (by decide) r0089S0N2708
#print axioms r0089
end HopfSpec.MixedReport.FrozenRows.RowBatch
