import Round2uBatch0141P0
import Round2uBatch0141P1
import Round2uBatch0141P2
import Round2uBatch0141P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0141S0N1536 : Budget r0141Packed 141 r0141Den 0 1536 2403 := @join r0141Packed 141 r0141Den 0 768 768 1056 1347 r0141Part0 r0141Part1
private theorem r0141S1536N1172 : Budget r0141Packed 141 r0141Den 1536 1172 1388 := @join r0141Packed 141 r0141Den 1536 768 404 1363 25 r0141Part2 r0141Part3
private theorem r0141S0N2708 : Budget r0141Packed 141 r0141Den 0 2708 3791 := @join r0141Packed 141 r0141Den 0 1536 1172 2403 1388 r0141S0N1536 r0141S1536N1172
theorem r0141 : (∑ j : Row, |coeff 141 j|) ≤ 8/10^11 :=
  close_row 141 (p:=r0141Packed) (d:=r0141Den) (b:=3791) r0141Bits r0141Scale (by decide) r0141S0N2708
#print axioms r0141
end HopfSpec.MixedReport.FrozenRows.RowBatch
