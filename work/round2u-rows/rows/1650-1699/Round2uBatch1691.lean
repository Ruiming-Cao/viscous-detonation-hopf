import Round2uBatch1691P0
import Round2uBatch1691P1
import Round2uBatch1691P2
import Round2uBatch1691P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1691S0N1536 : Budget r1691Packed 1691 r1691Den 0 1536 96 := @join r1691Packed 1691 r1691Den 0 768 768 48 48 r1691Part0 r1691Part1
private theorem r1691S1536N1172 : Budget r1691Packed 1691 r1691Den 1536 1172 711 := @join r1691Packed 1691 r1691Den 1536 768 404 686 25 r1691Part2 r1691Part3
private theorem r1691S0N2708 : Budget r1691Packed 1691 r1691Den 0 2708 807 := @join r1691Packed 1691 r1691Den 0 1536 1172 96 711 r1691S0N1536 r1691S1536N1172
theorem r1691 : (∑ j : Row, |coeff 1691 j|) ≤ 8/10^11 :=
  close_row 1691 (p:=r1691Packed) (d:=r1691Den) (b:=807) r1691Bits r1691Scale (by decide) r1691S0N2708
#print axioms r1691
end HopfSpec.MixedReport.FrozenRows.RowBatch
