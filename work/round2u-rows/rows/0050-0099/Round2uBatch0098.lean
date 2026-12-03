import Round2uBatch0098P0
import Round2uBatch0098P1
import Round2uBatch0098P2
import Round2uBatch0098P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0098S0N1536 : Budget r0098Packed 98 r0098Den 0 1536 4335 := @join r0098Packed 98 r0098Den 0 768 768 2038 2297 r0098Part0 r0098Part1
private theorem r0098S1536N1172 : Budget r0098Packed 98 r0098Den 1536 1172 2351 := @join r0098Packed 98 r0098Den 1536 768 404 2326 25 r0098Part2 r0098Part3
private theorem r0098S0N2708 : Budget r0098Packed 98 r0098Den 0 2708 6686 := @join r0098Packed 98 r0098Den 0 1536 1172 4335 2351 r0098S0N1536 r0098S1536N1172
theorem r0098 : (∑ j : Row, |coeff 98 j|) ≤ 8/10^11 :=
  close_row 98 (p:=r0098Packed) (d:=r0098Den) (b:=6686) r0098Bits r0098Scale (by decide) r0098S0N2708
#print axioms r0098
end HopfSpec.MixedReport.FrozenRows.RowBatch
