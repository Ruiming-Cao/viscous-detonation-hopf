import Round2uBatch0076P0
import Round2uBatch0076P1
import Round2uBatch0076P2
import Round2uBatch0076P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0076S0N1536 : Budget r0076Packed 76 r0076Den 0 1536 1067 := @join r0076Packed 76 r0076Den 0 768 768 496 571 r0076Part0 r0076Part1
private theorem r0076S1536N1172 : Budget r0076Packed 76 r0076Den 1536 1172 624 := @join r0076Packed 76 r0076Den 1536 768 404 599 25 r0076Part2 r0076Part3
private theorem r0076S0N2708 : Budget r0076Packed 76 r0076Den 0 2708 1691 := @join r0076Packed 76 r0076Den 0 1536 1172 1067 624 r0076S0N1536 r0076S1536N1172
theorem r0076 : (∑ j : Row, |coeff 76 j|) ≤ 8/10^11 :=
  close_row 76 (p:=r0076Packed) (d:=r0076Den) (b:=1691) r0076Bits r0076Scale (by decide) r0076S0N2708
#print axioms r0076
end HopfSpec.MixedReport.FrozenRows.RowBatch
