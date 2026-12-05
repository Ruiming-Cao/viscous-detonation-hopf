import Round2uBatch1110P0
import Round2uBatch1110P1
import Round2uBatch1110P2
import Round2uBatch1110P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1110S0N1536 : Budget r1110Packed 1110 r1110Den 0 1536 1352 := @join r1110Packed 1110 r1110Den 0 768 768 48 1304 r1110Part0 r1110Part1
private theorem r1110S1536N1172 : Budget r1110Packed 1110 r1110Den 1536 1172 2484 := @join r1110Packed 1110 r1110Den 1536 768 404 2458 26 r1110Part2 r1110Part3
private theorem r1110S0N2708 : Budget r1110Packed 1110 r1110Den 0 2708 3836 := @join r1110Packed 1110 r1110Den 0 1536 1172 1352 2484 r1110S0N1536 r1110S1536N1172
theorem r1110 : (∑ j : Row, |coeff 1110 j|) ≤ 8/10^11 :=
  close_row 1110 (p:=r1110Packed) (d:=r1110Den) (b:=3836) r1110Bits r1110Scale (by decide) r1110S0N2708
#print axioms r1110
end HopfSpec.MixedReport.FrozenRows.RowBatch
