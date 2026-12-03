import Round2uBatch0043P0
import Round2uBatch0043P1
import Round2uBatch0043P2
import Round2uBatch0043P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0043S0N1536 : Budget r0043Packed 43 r0043Den 0 1536 1509 := @join r0043Packed 43 r0043Den 0 768 768 744 765 r0043Part0 r0043Part1
private theorem r0043S1536N1172 : Budget r0043Packed 43 r0043Den 1536 1172 772 := @join r0043Packed 43 r0043Den 1536 768 404 747 25 r0043Part2 r0043Part3
private theorem r0043S0N2708 : Budget r0043Packed 43 r0043Den 0 2708 2281 := @join r0043Packed 43 r0043Den 0 1536 1172 1509 772 r0043S0N1536 r0043S1536N1172
theorem r0043 : (∑ j : Row, |coeff 43 j|) ≤ 8/10^11 :=
  close_row 43 (p:=r0043Packed) (d:=r0043Den) (b:=2281) r0043Bits r0043Scale (by decide) r0043S0N2708
#print axioms r0043
end HopfSpec.MixedReport.FrozenRows.RowBatch
