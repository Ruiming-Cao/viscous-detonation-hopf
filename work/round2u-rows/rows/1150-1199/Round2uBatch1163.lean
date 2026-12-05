import Round2uBatch1163P0
import Round2uBatch1163P1
import Round2uBatch1163P2
import Round2uBatch1163P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1163S0N1536 : Budget r1163Packed 1163 r1163Den 0 1536 518 := @join r1163Packed 1163 r1163Den 0 768 768 48 470 r1163Part0 r1163Part1
private theorem r1163S1536N1172 : Budget r1163Packed 1163 r1163Den 1536 1172 745 := @join r1163Packed 1163 r1163Den 1536 768 404 720 25 r1163Part2 r1163Part3
private theorem r1163S0N2708 : Budget r1163Packed 1163 r1163Den 0 2708 1263 := @join r1163Packed 1163 r1163Den 0 1536 1172 518 745 r1163S0N1536 r1163S1536N1172
theorem r1163 : (∑ j : Row, |coeff 1163 j|) ≤ 8/10^11 :=
  close_row 1163 (p:=r1163Packed) (d:=r1163Den) (b:=1263) r1163Bits r1163Scale (by decide) r1163S0N2708
#print axioms r1163
end HopfSpec.MixedReport.FrozenRows.RowBatch
