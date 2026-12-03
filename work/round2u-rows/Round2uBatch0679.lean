import Round2uBatch0679P0
import Round2uBatch0679P1
import Round2uBatch0679P2
import Round2uBatch0679P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0679S0N1536 : Budget r0679Packed 679 r0679Den 0 1536 977 := @join r0679Packed 679 r0679Den 0 768 768 171 806 r0679Part0 r0679Part1
private theorem r0679S1536N1172 : Budget r0679Packed 679 r0679Den 1536 1172 787 := @join r0679Packed 679 r0679Den 1536 768 404 762 25 r0679Part2 r0679Part3
private theorem r0679S0N2708 : Budget r0679Packed 679 r0679Den 0 2708 1764 := @join r0679Packed 679 r0679Den 0 1536 1172 977 787 r0679S0N1536 r0679S1536N1172
theorem r0679 : (∑ j : Row, |coeff 679 j|) ≤ 8/10^11 :=
  close_row 679 (p:=r0679Packed) (d:=r0679Den) (b:=1764) r0679Bits r0679Scale (by decide) r0679S0N2708
#print axioms r0679
end HopfSpec.MixedReport.FrozenRows.RowBatch
