import Round2uBatch1442P0
import Round2uBatch1442P1
import Round2uBatch1442P2
import Round2uBatch1442P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1442S0N1536 : Budget r1442Packed 1442 r1442Den 0 1536 447 := @join r1442Packed 1442 r1442Den 0 768 768 48 399 r1442Part0 r1442Part1
private theorem r1442S1536N1172 : Budget r1442Packed 1442 r1442Den 1536 1172 2320 := @join r1442Packed 1442 r1442Den 1536 768 404 2295 25 r1442Part2 r1442Part3
private theorem r1442S0N2708 : Budget r1442Packed 1442 r1442Den 0 2708 2767 := @join r1442Packed 1442 r1442Den 0 1536 1172 447 2320 r1442S0N1536 r1442S1536N1172
theorem r1442 : (∑ j : Row, |coeff 1442 j|) ≤ 8/10^11 :=
  close_row 1442 (p:=r1442Packed) (d:=r1442Den) (b:=2767) r1442Bits r1442Scale (by decide) r1442S0N2708
#print axioms r1442
end HopfSpec.MixedReport.FrozenRows.RowBatch
