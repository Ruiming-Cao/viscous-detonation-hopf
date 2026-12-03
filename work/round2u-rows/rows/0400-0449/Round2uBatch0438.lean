import Round2uBatch0438P0
import Round2uBatch0438P1
import Round2uBatch0438P2
import Round2uBatch0438P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0438S0N1536 : Budget r0438Packed 438 r0438Den 0 1536 3401 := @join r0438Packed 438 r0438Den 0 768 768 1050 2351 r0438Part0 r0438Part1
private theorem r0438S1536N1172 : Budget r0438Packed 438 r0438Den 1536 1172 2334 := @join r0438Packed 438 r0438Den 1536 768 404 2309 25 r0438Part2 r0438Part3
private theorem r0438S0N2708 : Budget r0438Packed 438 r0438Den 0 2708 5735 := @join r0438Packed 438 r0438Den 0 1536 1172 3401 2334 r0438S0N1536 r0438S1536N1172
theorem r0438 : (∑ j : Row, |coeff 438 j|) ≤ 8/10^11 :=
  close_row 438 (p:=r0438Packed) (d:=r0438Den) (b:=5735) r0438Bits r0438Scale (by decide) r0438S0N2708
#print axioms r0438
end HopfSpec.MixedReport.FrozenRows.RowBatch
