import Round2uBatch0315P0
import Round2uBatch0315P1
import Round2uBatch0315P2
import Round2uBatch0315P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0315S0N1536 : Budget r0315Packed 315 r0315Den 0 1536 1269 := @join r0315Packed 315 r0315Den 0 768 768 497 772 r0315Part0 r0315Part1
private theorem r0315S1536N1172 : Budget r0315Packed 315 r0315Den 1536 1172 780 := @join r0315Packed 315 r0315Den 1536 768 404 755 25 r0315Part2 r0315Part3
private theorem r0315S0N2708 : Budget r0315Packed 315 r0315Den 0 2708 2049 := @join r0315Packed 315 r0315Den 0 1536 1172 1269 780 r0315S0N1536 r0315S1536N1172
theorem r0315 : (∑ j : Row, |coeff 315 j|) ≤ 8/10^11 :=
  close_row 315 (p:=r0315Packed) (d:=r0315Den) (b:=2049) r0315Bits r0315Scale (by decide) r0315S0N2708
#print axioms r0315
end HopfSpec.MixedReport.FrozenRows.RowBatch
