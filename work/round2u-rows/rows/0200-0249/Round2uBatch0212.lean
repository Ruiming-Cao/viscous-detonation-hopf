import Round2uBatch0212P0
import Round2uBatch0212P1
import Round2uBatch0212P2
import Round2uBatch0212P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0212S0N1536 : Budget r0212Packed 212 r0212Den 0 1536 996 := @join r0212Packed 212 r0212Den 0 768 768 409 587 r0212Part0 r0212Part1
private theorem r0212S1536N1172 : Budget r0212Packed 212 r0212Den 1536 1172 561 := @join r0212Packed 212 r0212Den 1536 768 404 536 25 r0212Part2 r0212Part3
private theorem r0212S0N2708 : Budget r0212Packed 212 r0212Den 0 2708 1557 := @join r0212Packed 212 r0212Den 0 1536 1172 996 561 r0212S0N1536 r0212S1536N1172
theorem r0212 : (∑ j : Row, |coeff 212 j|) ≤ 8/10^11 :=
  close_row 212 (p:=r0212Packed) (d:=r0212Den) (b:=1557) r0212Bits r0212Scale (by decide) r0212S0N2708
#print axioms r0212
end HopfSpec.MixedReport.FrozenRows.RowBatch
