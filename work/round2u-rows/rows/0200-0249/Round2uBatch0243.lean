import Round2uBatch0243P0
import Round2uBatch0243P1
import Round2uBatch0243P2
import Round2uBatch0243P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0243S0N1536 : Budget r0243Packed 243 r0243Den 0 1536 1339 := @join r0243Packed 243 r0243Den 0 768 768 567 772 r0243Part0 r0243Part1
private theorem r0243S1536N1172 : Budget r0243Packed 243 r0243Den 1536 1172 816 := @join r0243Packed 243 r0243Den 1536 768 404 791 25 r0243Part2 r0243Part3
private theorem r0243S0N2708 : Budget r0243Packed 243 r0243Den 0 2708 2155 := @join r0243Packed 243 r0243Den 0 1536 1172 1339 816 r0243S0N1536 r0243S1536N1172
theorem r0243 : (∑ j : Row, |coeff 243 j|) ≤ 8/10^11 :=
  close_row 243 (p:=r0243Packed) (d:=r0243Den) (b:=2155) r0243Bits r0243Scale (by decide) r0243S0N2708
#print axioms r0243
end HopfSpec.MixedReport.FrozenRows.RowBatch
