import Round2uBatch0229P0
import Round2uBatch0229P1
import Round2uBatch0229P2
import Round2uBatch0229P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0229S0N1536 : Budget r0229Packed 229 r0229Den 0 1536 2193 := @join r0229Packed 229 r0229Den 0 768 768 914 1279 r0229Part0 r0229Part1
private theorem r0229S1536N1172 : Budget r0229Packed 229 r0229Den 1536 1172 1251 := @join r0229Packed 229 r0229Den 1536 768 404 1226 25 r0229Part2 r0229Part3
private theorem r0229S0N2708 : Budget r0229Packed 229 r0229Den 0 2708 3444 := @join r0229Packed 229 r0229Den 0 1536 1172 2193 1251 r0229S0N1536 r0229S1536N1172
theorem r0229 : (∑ j : Row, |coeff 229 j|) ≤ 8/10^11 :=
  close_row 229 (p:=r0229Packed) (d:=r0229Den) (b:=3444) r0229Bits r0229Scale (by decide) r0229S0N2708
#print axioms r0229
end HopfSpec.MixedReport.FrozenRows.RowBatch
