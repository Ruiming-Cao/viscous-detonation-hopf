import Round2uBatch0821P0
import Round2uBatch0821P1
import Round2uBatch0821P2
import Round2uBatch0821P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0821S0N1536 : Budget r0821Packed 821 r0821Den 0 1536 1332 := @join r0821Packed 821 r0821Den 0 768 768 48 1284 r0821Part0 r0821Part1
private theorem r0821S1536N1172 : Budget r0821Packed 821 r0821Den 1536 1172 1326 := @join r0821Packed 821 r0821Den 1536 768 404 1301 25 r0821Part2 r0821Part3
private theorem r0821S0N2708 : Budget r0821Packed 821 r0821Den 0 2708 2658 := @join r0821Packed 821 r0821Den 0 1536 1172 1332 1326 r0821S0N1536 r0821S1536N1172
theorem r0821 : (∑ j : Row, |coeff 821 j|) ≤ 8/10^11 :=
  close_row 821 (p:=r0821Packed) (d:=r0821Den) (b:=2658) r0821Bits r0821Scale (by decide) r0821S0N2708
#print axioms r0821
end HopfSpec.MixedReport.FrozenRows.RowBatch
