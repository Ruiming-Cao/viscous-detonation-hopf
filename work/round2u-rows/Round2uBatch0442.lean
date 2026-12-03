import Round2uBatch0442P0
import Round2uBatch0442P1
import Round2uBatch0442P2
import Round2uBatch0442P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0442S0N1536 : Budget r0442Packed 442 r0442Den 0 1536 3264 := @join r0442Packed 442 r0442Den 0 768 768 1031 2233 r0442Part0 r0442Part1
private theorem r0442S1536N1172 : Budget r0442Packed 442 r0442Den 1536 1172 2231 := @join r0442Packed 442 r0442Den 1536 768 404 2206 25 r0442Part2 r0442Part3
private theorem r0442S0N2708 : Budget r0442Packed 442 r0442Den 0 2708 5495 := @join r0442Packed 442 r0442Den 0 1536 1172 3264 2231 r0442S0N1536 r0442S1536N1172
theorem r0442 : (∑ j : Row, |coeff 442 j|) ≤ 8/10^11 :=
  close_row 442 (p:=r0442Packed) (d:=r0442Den) (b:=5495) r0442Bits r0442Scale (by decide) r0442S0N2708
#print axioms r0442
end HopfSpec.MixedReport.FrozenRows.RowBatch
