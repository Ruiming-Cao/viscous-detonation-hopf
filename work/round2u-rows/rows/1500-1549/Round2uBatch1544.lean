import Round2uBatch1544P0
import Round2uBatch1544P1
import Round2uBatch1544P2
import Round2uBatch1544P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1544S0N1536 : Budget r1544Packed 1544 r1544Den 0 1536 96 := @join r1544Packed 1544 r1544Den 0 768 768 48 48 r1544Part0 r1544Part1
private theorem r1544S1536N1172 : Budget r1544Packed 1544 r1544Den 1536 1172 611 := @join r1544Packed 1544 r1544Den 1536 768 404 586 25 r1544Part2 r1544Part3
private theorem r1544S0N2708 : Budget r1544Packed 1544 r1544Den 0 2708 707 := @join r1544Packed 1544 r1544Den 0 1536 1172 96 611 r1544S0N1536 r1544S1536N1172
theorem r1544 : (∑ j : Row, |coeff 1544 j|) ≤ 8/10^11 :=
  close_row 1544 (p:=r1544Packed) (d:=r1544Den) (b:=707) r1544Bits r1544Scale (by decide) r1544S0N2708
#print axioms r1544
end HopfSpec.MixedReport.FrozenRows.RowBatch
