import Round2uBatch1167P0
import Round2uBatch1167P1
import Round2uBatch1167P2
import Round2uBatch1167P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1167S0N1536 : Budget r1167Packed 1167 r1167Den 0 1536 501 := @join r1167Packed 1167 r1167Den 0 768 768 48 453 r1167Part0 r1167Part1
private theorem r1167S1536N1172 : Budget r1167Packed 1167 r1167Den 1536 1172 820 := @join r1167Packed 1167 r1167Den 1536 768 404 795 25 r1167Part2 r1167Part3
private theorem r1167S0N2708 : Budget r1167Packed 1167 r1167Den 0 2708 1321 := @join r1167Packed 1167 r1167Den 0 1536 1172 501 820 r1167S0N1536 r1167S1536N1172
theorem r1167 : (∑ j : Row, |coeff 1167 j|) ≤ 8/10^11 :=
  close_row 1167 (p:=r1167Packed) (d:=r1167Den) (b:=1321) r1167Bits r1167Scale (by decide) r1167S0N2708
#print axioms r1167
end HopfSpec.MixedReport.FrozenRows.RowBatch
