import Round2uBatch0668P0
import Round2uBatch0668P1
import Round2uBatch0668P2
import Round2uBatch0668P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0668S0N1536 : Budget r0668Packed 668 r0668Den 0 1536 686 := @join r0668Packed 668 r0668Den 0 768 768 116 570 r0668Part0 r0668Part1
private theorem r0668S1536N1172 : Budget r0668Packed 668 r0668Den 1536 1172 587 := @join r0668Packed 668 r0668Den 1536 768 404 562 25 r0668Part2 r0668Part3
private theorem r0668S0N2708 : Budget r0668Packed 668 r0668Den 0 2708 1273 := @join r0668Packed 668 r0668Den 0 1536 1172 686 587 r0668S0N1536 r0668S1536N1172
theorem r0668 : (∑ j : Row, |coeff 668 j|) ≤ 8/10^11 :=
  close_row 668 (p:=r0668Packed) (d:=r0668Den) (b:=1273) r0668Bits r0668Scale (by decide) r0668S0N2708
#print axioms r0668
end HopfSpec.MixedReport.FrozenRows.RowBatch
