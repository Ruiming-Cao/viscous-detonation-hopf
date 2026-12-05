import Round2uBatch2243P0
import Round2uBatch2243P1
import Round2uBatch2243P2
import Round2uBatch2243P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2243S0N1536 : Budget r2243Packed 2243 r2243Den 0 1536 96 := @join r2243Packed 2243 r2243Den 0 768 768 48 48 r2243Part0 r2243Part1
private theorem r2243S1536N1172 : Budget r2243Packed 2243 r2243Den 1536 1172 142 := @join r2243Packed 2243 r2243Den 1536 768 404 109 33 r2243Part2 r2243Part3
private theorem r2243S0N2708 : Budget r2243Packed 2243 r2243Den 0 2708 238 := @join r2243Packed 2243 r2243Den 0 1536 1172 96 142 r2243S0N1536 r2243S1536N1172
theorem r2243 : (∑ j : Row, |coeff 2243 j|) ≤ 8/10^11 :=
  close_row 2243 (p:=r2243Packed) (d:=r2243Den) (b:=238) r2243Bits r2243Scale (by decide) r2243S0N2708
#print axioms r2243
end HopfSpec.MixedReport.FrozenRows.RowBatch
