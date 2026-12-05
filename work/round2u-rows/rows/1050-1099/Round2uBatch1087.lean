import Round2uBatch1087P0
import Round2uBatch1087P1
import Round2uBatch1087P2
import Round2uBatch1087P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1087S0N1536 : Budget r1087Packed 1087 r1087Den 0 1536 579 := @join r1087Packed 1087 r1087Den 0 768 768 48 531 r1087Part0 r1087Part1
private theorem r1087S1536N1172 : Budget r1087Packed 1087 r1087Den 1536 1172 777 := @join r1087Packed 1087 r1087Den 1536 768 404 752 25 r1087Part2 r1087Part3
private theorem r1087S0N2708 : Budget r1087Packed 1087 r1087Den 0 2708 1356 := @join r1087Packed 1087 r1087Den 0 1536 1172 579 777 r1087S0N1536 r1087S1536N1172
theorem r1087 : (∑ j : Row, |coeff 1087 j|) ≤ 8/10^11 :=
  close_row 1087 (p:=r1087Packed) (d:=r1087Den) (b:=1356) r1087Bits r1087Scale (by decide) r1087S0N2708
#print axioms r1087
end HopfSpec.MixedReport.FrozenRows.RowBatch
