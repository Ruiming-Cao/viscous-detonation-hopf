import Round2uBatch0110P0
import Round2uBatch0110P1
import Round2uBatch0110P2
import Round2uBatch0110P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0110S0N1536 : Budget r0110Packed 110 r0110Den 0 1536 4324 := @join r0110Packed 110 r0110Den 0 768 768 2001 2323 r0110Part0 r0110Part1
private theorem r0110S1536N1172 : Budget r0110Packed 110 r0110Den 1536 1172 2413 := @join r0110Packed 110 r0110Den 1536 768 404 2387 26 r0110Part2 r0110Part3
private theorem r0110S0N2708 : Budget r0110Packed 110 r0110Den 0 2708 6737 := @join r0110Packed 110 r0110Den 0 1536 1172 4324 2413 r0110S0N1536 r0110S1536N1172
theorem r0110 : (∑ j : Row, |coeff 110 j|) ≤ 8/10^11 :=
  close_row 110 (p:=r0110Packed) (d:=r0110Den) (b:=6737) r0110Bits r0110Scale (by decide) r0110S0N2708
#print axioms r0110
end HopfSpec.MixedReport.FrozenRows.RowBatch
