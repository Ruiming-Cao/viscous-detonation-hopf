import Round2uBatch0360P0
import Round2uBatch0360P1
import Round2uBatch0360P2
import Round2uBatch0360P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0360S0N1536 : Budget r0360Packed 360 r0360Den 0 1536 916 := @join r0360Packed 360 r0360Den 0 768 768 316 600 r0360Part0 r0360Part1
private theorem r0360S1536N1172 : Budget r0360Packed 360 r0360Den 1536 1172 645 := @join r0360Packed 360 r0360Den 1536 768 404 620 25 r0360Part2 r0360Part3
private theorem r0360S0N2708 : Budget r0360Packed 360 r0360Den 0 2708 1561 := @join r0360Packed 360 r0360Den 0 1536 1172 916 645 r0360S0N1536 r0360S1536N1172
theorem r0360 : (∑ j : Row, |coeff 360 j|) ≤ 8/10^11 :=
  close_row 360 (p:=r0360Packed) (d:=r0360Den) (b:=1561) r0360Bits r0360Scale (by decide) r0360S0N2708
#print axioms r0360
end HopfSpec.MixedReport.FrozenRows.RowBatch
