import Round2uBatch0106P0
import Round2uBatch0106P1
import Round2uBatch0106P2
import Round2uBatch0106P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0106S0N1536 : Budget r0106Packed 106 r0106Den 0 1536 4236 := @join r0106Packed 106 r0106Den 0 768 768 2017 2219 r0106Part0 r0106Part1
private theorem r0106S1536N1172 : Budget r0106Packed 106 r0106Den 1536 1172 2592 := @join r0106Packed 106 r0106Den 1536 768 404 2565 27 r0106Part2 r0106Part3
private theorem r0106S0N2708 : Budget r0106Packed 106 r0106Den 0 2708 6828 := @join r0106Packed 106 r0106Den 0 1536 1172 4236 2592 r0106S0N1536 r0106S1536N1172
theorem r0106 : (∑ j : Row, |coeff 106 j|) ≤ 8/10^11 :=
  close_row 106 (p:=r0106Packed) (d:=r0106Den) (b:=6828) r0106Bits r0106Scale (by decide) r0106S0N2708
#print axioms r0106
end HopfSpec.MixedReport.FrozenRows.RowBatch
