import Round2uBatch0240P0
import Round2uBatch0240P1
import Round2uBatch0240P2
import Round2uBatch0240P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0240S0N1536 : Budget r0240Packed 240 r0240Den 0 1536 982 := @join r0240Packed 240 r0240Den 0 768 768 391 591 r0240Part0 r0240Part1
private theorem r0240S1536N1172 : Budget r0240Packed 240 r0240Den 1536 1172 577 := @join r0240Packed 240 r0240Den 1536 768 404 552 25 r0240Part2 r0240Part3
private theorem r0240S0N2708 : Budget r0240Packed 240 r0240Den 0 2708 1559 := @join r0240Packed 240 r0240Den 0 1536 1172 982 577 r0240S0N1536 r0240S1536N1172
theorem r0240 : (∑ j : Row, |coeff 240 j|) ≤ 8/10^11 :=
  close_row 240 (p:=r0240Packed) (d:=r0240Den) (b:=1559) r0240Bits r0240Scale (by decide) r0240S0N2708
#print axioms r0240
end HopfSpec.MixedReport.FrozenRows.RowBatch
