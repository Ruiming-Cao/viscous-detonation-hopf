import Round2uBatch1711P0
import Round2uBatch1711P1
import Round2uBatch1711P2
import Round2uBatch1711P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1711S0N1536 : Budget r1711Packed 1711 r1711Den 0 1536 96 := @join r1711Packed 1711 r1711Den 0 768 768 48 48 r1711Part0 r1711Part1
private theorem r1711S1536N1172 : Budget r1711Packed 1711 r1711Den 1536 1172 622 := @join r1711Packed 1711 r1711Den 1536 768 404 597 25 r1711Part2 r1711Part3
private theorem r1711S0N2708 : Budget r1711Packed 1711 r1711Den 0 2708 718 := @join r1711Packed 1711 r1711Den 0 1536 1172 96 622 r1711S0N1536 r1711S1536N1172
theorem r1711 : (∑ j : Row, |coeff 1711 j|) ≤ 8/10^11 :=
  close_row 1711 (p:=r1711Packed) (d:=r1711Den) (b:=718) r1711Bits r1711Scale (by decide) r1711S0N2708
#print axioms r1711
end HopfSpec.MixedReport.FrozenRows.RowBatch
