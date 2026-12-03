import Round2uBatch0560P0
import Round2uBatch0560P1
import Round2uBatch0560P2
import Round2uBatch0560P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0560S0N1536 : Budget r0560Packed 560 r0560Den 0 1536 761 := @join r0560Packed 560 r0560Den 0 768 768 187 574 r0560Part0 r0560Part1
private theorem r0560S1536N1172 : Budget r0560Packed 560 r0560Den 1536 1172 614 := @join r0560Packed 560 r0560Den 1536 768 404 589 25 r0560Part2 r0560Part3
private theorem r0560S0N2708 : Budget r0560Packed 560 r0560Den 0 2708 1375 := @join r0560Packed 560 r0560Den 0 1536 1172 761 614 r0560S0N1536 r0560S1536N1172
theorem r0560 : (∑ j : Row, |coeff 560 j|) ≤ 8/10^11 :=
  close_row 560 (p:=r0560Packed) (d:=r0560Den) (b:=1375) r0560Bits r0560Scale (by decide) r0560S0N2708
#print axioms r0560
end HopfSpec.MixedReport.FrozenRows.RowBatch
