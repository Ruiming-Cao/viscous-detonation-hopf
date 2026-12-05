import Round2uBatch0868P0
import Round2uBatch0868P1
import Round2uBatch0868P2
import Round2uBatch0868P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0868S0N1536 : Budget r0868Packed 868 r0868Den 0 1536 566 := @join r0868Packed 868 r0868Den 0 768 768 48 518 r0868Part0 r0868Part1
private theorem r0868S1536N1172 : Budget r0868Packed 868 r0868Den 1536 1172 601 := @join r0868Packed 868 r0868Den 1536 768 404 576 25 r0868Part2 r0868Part3
private theorem r0868S0N2708 : Budget r0868Packed 868 r0868Den 0 2708 1167 := @join r0868Packed 868 r0868Den 0 1536 1172 566 601 r0868S0N1536 r0868S1536N1172
theorem r0868 : (∑ j : Row, |coeff 868 j|) ≤ 8/10^11 :=
  close_row 868 (p:=r0868Packed) (d:=r0868Den) (b:=1167) r0868Bits r0868Scale (by decide) r0868S0N2708
#print axioms r0868
end HopfSpec.MixedReport.FrozenRows.RowBatch
