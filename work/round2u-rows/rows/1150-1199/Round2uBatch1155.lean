import Round2uBatch1155P0
import Round2uBatch1155P1
import Round2uBatch1155P2
import Round2uBatch1155P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1155S0N1536 : Budget r1155Packed 1155 r1155Den 0 1536 488 := @join r1155Packed 1155 r1155Den 0 768 768 48 440 r1155Part0 r1155Part1
private theorem r1155S1536N1172 : Budget r1155Packed 1155 r1155Den 1536 1172 799 := @join r1155Packed 1155 r1155Den 1536 768 404 774 25 r1155Part2 r1155Part3
private theorem r1155S0N2708 : Budget r1155Packed 1155 r1155Den 0 2708 1287 := @join r1155Packed 1155 r1155Den 0 1536 1172 488 799 r1155S0N1536 r1155S1536N1172
theorem r1155 : (∑ j : Row, |coeff 1155 j|) ≤ 8/10^11 :=
  close_row 1155 (p:=r1155Packed) (d:=r1155Den) (b:=1287) r1155Bits r1155Scale (by decide) r1155S0N2708
#print axioms r1155
end HopfSpec.MixedReport.FrozenRows.RowBatch
