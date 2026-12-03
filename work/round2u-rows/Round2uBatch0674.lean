import Round2uBatch0674P0
import Round2uBatch0674P1
import Round2uBatch0674P2
import Round2uBatch0674P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0674S0N1536 : Budget r0674Packed 674 r0674Den 0 1536 2689 := @join r0674Packed 674 r0674Den 0 768 768 341 2348 r0674Part0 r0674Part1
private theorem r0674S1536N1172 : Budget r0674Packed 674 r0674Den 1536 1172 2249 := @join r0674Packed 674 r0674Den 1536 768 404 2224 25 r0674Part2 r0674Part3
private theorem r0674S0N2708 : Budget r0674Packed 674 r0674Den 0 2708 4938 := @join r0674Packed 674 r0674Den 0 1536 1172 2689 2249 r0674S0N1536 r0674S1536N1172
theorem r0674 : (∑ j : Row, |coeff 674 j|) ≤ 8/10^11 :=
  close_row 674 (p:=r0674Packed) (d:=r0674Den) (b:=4938) r0674Bits r0674Scale (by decide) r0674S0N2708
#print axioms r0674
end HopfSpec.MixedReport.FrozenRows.RowBatch
