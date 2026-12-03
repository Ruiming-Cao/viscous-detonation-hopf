import Round2uBatch0506P0
import Round2uBatch0506P1
import Round2uBatch0506P2
import Round2uBatch0506P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0506S0N1536 : Budget r0506Packed 506 r0506Den 0 1536 3169 := @join r0506Packed 506 r0506Den 0 768 768 835 2334 r0506Part0 r0506Part1
private theorem r0506S1536N1172 : Budget r0506Packed 506 r0506Den 1536 1172 2430 := @join r0506Packed 506 r0506Den 1536 768 404 2404 26 r0506Part2 r0506Part3
private theorem r0506S0N2708 : Budget r0506Packed 506 r0506Den 0 2708 5599 := @join r0506Packed 506 r0506Den 0 1536 1172 3169 2430 r0506S0N1536 r0506S1536N1172
theorem r0506 : (∑ j : Row, |coeff 506 j|) ≤ 8/10^11 :=
  close_row 506 (p:=r0506Packed) (d:=r0506Den) (b:=5599) r0506Bits r0506Scale (by decide) r0506S0N2708
#print axioms r0506
end HopfSpec.MixedReport.FrozenRows.RowBatch
