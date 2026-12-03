import Round2uBatch0452P0
import Round2uBatch0452P1
import Round2uBatch0452P2
import Round2uBatch0452P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0452S0N1536 : Budget r0452Packed 452 r0452Den 0 1536 817 := @join r0452Packed 452 r0452Den 0 768 768 260 557 r0452Part0 r0452Part1
private theorem r0452S1536N1172 : Budget r0452Packed 452 r0452Den 1536 1172 587 := @join r0452Packed 452 r0452Den 1536 768 404 562 25 r0452Part2 r0452Part3
private theorem r0452S0N2708 : Budget r0452Packed 452 r0452Den 0 2708 1404 := @join r0452Packed 452 r0452Den 0 1536 1172 817 587 r0452S0N1536 r0452S1536N1172
theorem r0452 : (∑ j : Row, |coeff 452 j|) ≤ 8/10^11 :=
  close_row 452 (p:=r0452Packed) (d:=r0452Den) (b:=1404) r0452Bits r0452Scale (by decide) r0452S0N2708
#print axioms r0452
end HopfSpec.MixedReport.FrozenRows.RowBatch
