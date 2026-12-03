import Round2uBatch0661P0
import Round2uBatch0661P1
import Round2uBatch0661P2
import Round2uBatch0661P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0661S0N1536 : Budget r0661Packed 661 r0661Den 0 1536 1627 := @join r0661Packed 661 r0661Den 0 768 768 237 1390 r0661Part0 r0661Part1
private theorem r0661S1536N1172 : Budget r0661Packed 661 r0661Den 1536 1172 1357 := @join r0661Packed 661 r0661Den 1536 768 404 1332 25 r0661Part2 r0661Part3
private theorem r0661S0N2708 : Budget r0661Packed 661 r0661Den 0 2708 2984 := @join r0661Packed 661 r0661Den 0 1536 1172 1627 1357 r0661S0N1536 r0661S1536N1172
theorem r0661 : (∑ j : Row, |coeff 661 j|) ≤ 8/10^11 :=
  close_row 661 (p:=r0661Packed) (d:=r0661Den) (b:=2984) r0661Bits r0661Scale (by decide) r0661S0N2708
#print axioms r0661
end HopfSpec.MixedReport.FrozenRows.RowBatch
