import Round2uBatch2442P0
import Round2uBatch2442P1
import Round2uBatch2442P2
import Round2uBatch2442P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2442S0N1536 : Budget r2442Packed 2442 r2442Den 0 1536 96 := @join r2442Packed 2442 r2442Den 0 768 768 48 48 r2442Part0 r2442Part1
private theorem r2442S1536N1172 : Budget r2442Packed 2442 r2442Den 1536 1172 4198 := @join r2442Packed 2442 r2442Den 1536 768 404 48 4150 r2442Part2 r2442Part3
private theorem r2442S0N2708 : Budget r2442Packed 2442 r2442Den 0 2708 4294 := @join r2442Packed 2442 r2442Den 0 1536 1172 96 4198 r2442S0N1536 r2442S1536N1172
theorem r2442 : (∑ j : Row, |coeff 2442 j|) ≤ 8/10^11 :=
  close_row 2442 (p:=r2442Packed) (d:=r2442Den) (b:=4294) r2442Bits r2442Scale (by decide) r2442S0N2708
#print axioms r2442
end HopfSpec.MixedReport.FrozenRows.RowBatch
