import Round2uBatch0950P0
import Round2uBatch0950P1
import Round2uBatch0950P2
import Round2uBatch0950P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0950S0N1536 : Budget r0950Packed 950 r0950Den 0 1536 2029 := @join r0950Packed 950 r0950Den 0 768 768 48 1981 r0950Part0 r0950Part1
private theorem r0950S1536N1172 : Budget r0950Packed 950 r0950Den 1536 1172 2407 := @join r0950Packed 950 r0950Den 1536 768 404 2381 26 r0950Part2 r0950Part3
private theorem r0950S0N2708 : Budget r0950Packed 950 r0950Den 0 2708 4436 := @join r0950Packed 950 r0950Den 0 1536 1172 2029 2407 r0950S0N1536 r0950S1536N1172
theorem r0950 : (∑ j : Row, |coeff 950 j|) ≤ 8/10^11 :=
  close_row 950 (p:=r0950Packed) (d:=r0950Den) (b:=4436) r0950Bits r0950Scale (by decide) r0950S0N2708
#print axioms r0950
end HopfSpec.MixedReport.FrozenRows.RowBatch
