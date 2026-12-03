import Round2uBatch0232P0
import Round2uBatch0232P1
import Round2uBatch0232P2
import Round2uBatch0232P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0232S0N1536 : Budget r0232Packed 232 r0232Den 0 1536 973 := @join r0232Packed 232 r0232Den 0 768 768 398 575 r0232Part0 r0232Part1
private theorem r0232S1536N1172 : Budget r0232Packed 232 r0232Den 1536 1172 591 := @join r0232Packed 232 r0232Den 1536 768 404 566 25 r0232Part2 r0232Part3
private theorem r0232S0N2708 : Budget r0232Packed 232 r0232Den 0 2708 1564 := @join r0232Packed 232 r0232Den 0 1536 1172 973 591 r0232S0N1536 r0232S1536N1172
theorem r0232 : (∑ j : Row, |coeff 232 j|) ≤ 8/10^11 :=
  close_row 232 (p:=r0232Packed) (d:=r0232Den) (b:=1564) r0232Bits r0232Scale (by decide) r0232S0N2708
#print axioms r0232
end HopfSpec.MixedReport.FrozenRows.RowBatch
