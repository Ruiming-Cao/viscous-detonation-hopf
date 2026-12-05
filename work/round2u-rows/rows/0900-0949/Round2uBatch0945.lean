import Round2uBatch0945P0
import Round2uBatch0945P1
import Round2uBatch0945P2
import Round2uBatch0945P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0945S0N1536 : Budget r0945Packed 945 r0945Den 0 1536 1104 := @join r0945Packed 945 r0945Den 0 768 768 48 1056 r0945Part0 r0945Part1
private theorem r0945S1536N1172 : Budget r0945Packed 945 r0945Den 1536 1172 1449 := @join r0945Packed 945 r0945Den 1536 768 404 1424 25 r0945Part2 r0945Part3
private theorem r0945S0N2708 : Budget r0945Packed 945 r0945Den 0 2708 2553 := @join r0945Packed 945 r0945Den 0 1536 1172 1104 1449 r0945S0N1536 r0945S1536N1172
theorem r0945 : (∑ j : Row, |coeff 945 j|) ≤ 8/10^11 :=
  close_row 945 (p:=r0945Packed) (d:=r0945Den) (b:=2553) r0945Bits r0945Scale (by decide) r0945S0N2708
#print axioms r0945
end HopfSpec.MixedReport.FrozenRows.RowBatch
