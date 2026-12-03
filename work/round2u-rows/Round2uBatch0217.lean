import Round2uBatch0217P0
import Round2uBatch0217P1
import Round2uBatch0217P2
import Round2uBatch0217P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0217S0N1536 : Budget r0217Packed 217 r0217Den 0 1536 2225 := @join r0217Packed 217 r0217Den 0 768 768 939 1286 r0217Part0 r0217Part1
private theorem r0217S1536N1172 : Budget r0217Packed 217 r0217Den 1536 1172 1314 := @join r0217Packed 217 r0217Den 1536 768 404 1289 25 r0217Part2 r0217Part3
private theorem r0217S0N2708 : Budget r0217Packed 217 r0217Den 0 2708 3539 := @join r0217Packed 217 r0217Den 0 1536 1172 2225 1314 r0217S0N1536 r0217S1536N1172
theorem r0217 : (∑ j : Row, |coeff 217 j|) ≤ 8/10^11 :=
  close_row 217 (p:=r0217Packed) (d:=r0217Den) (b:=3539) r0217Bits r0217Scale (by decide) r0217S0N2708
#print axioms r0217
end HopfSpec.MixedReport.FrozenRows.RowBatch
