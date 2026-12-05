import Round2uBatch1539P0
import Round2uBatch1539P1
import Round2uBatch1539P2
import Round2uBatch1539P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1539S0N1536 : Budget r1539Packed 1539 r1539Den 0 1536 117 := @join r1539Packed 1539 r1539Den 0 768 768 48 69 r1539Part0 r1539Part1
private theorem r1539S1536N1172 : Budget r1539Packed 1539 r1539Den 1536 1172 844 := @join r1539Packed 1539 r1539Den 1536 768 404 819 25 r1539Part2 r1539Part3
private theorem r1539S0N2708 : Budget r1539Packed 1539 r1539Den 0 2708 961 := @join r1539Packed 1539 r1539Den 0 1536 1172 117 844 r1539S0N1536 r1539S1536N1172
theorem r1539 : (∑ j : Row, |coeff 1539 j|) ≤ 8/10^11 :=
  close_row 1539 (p:=r1539Packed) (d:=r1539Den) (b:=961) r1539Bits r1539Scale (by decide) r1539S0N2708
#print axioms r1539
end HopfSpec.MixedReport.FrozenRows.RowBatch
