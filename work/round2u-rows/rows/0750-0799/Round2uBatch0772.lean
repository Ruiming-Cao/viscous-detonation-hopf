import Round2uBatch0772P0
import Round2uBatch0772P1
import Round2uBatch0772P2
import Round2uBatch0772P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0772S0N1536 : Budget r0772Packed 772 r0772Den 0 1536 592 := @join r0772Packed 772 r0772Den 0 768 768 48 544 r0772Part0 r0772Part1
private theorem r0772S1536N1172 : Budget r0772Packed 772 r0772Den 1536 1172 630 := @join r0772Packed 772 r0772Den 1536 768 404 605 25 r0772Part2 r0772Part3
private theorem r0772S0N2708 : Budget r0772Packed 772 r0772Den 0 2708 1222 := @join r0772Packed 772 r0772Den 0 1536 1172 592 630 r0772S0N1536 r0772S1536N1172
theorem r0772 : (∑ j : Row, |coeff 772 j|) ≤ 8/10^11 :=
  close_row 772 (p:=r0772Packed) (d:=r0772Den) (b:=1222) r0772Bits r0772Scale (by decide) r0772S0N2708
#print axioms r0772
end HopfSpec.MixedReport.FrozenRows.RowBatch
