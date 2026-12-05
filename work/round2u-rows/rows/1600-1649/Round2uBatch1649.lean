import Round2uBatch1649P0
import Round2uBatch1649P1
import Round2uBatch1649P2
import Round2uBatch1649P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1649S0N1536 : Budget r1649Packed 1649 r1649Den 0 1536 96 := @join r1649Packed 1649 r1649Den 0 768 768 48 48 r1649Part0 r1649Part1
private theorem r1649S1536N1172 : Budget r1649Packed 1649 r1649Den 1536 1172 1210 := @join r1649Packed 1649 r1649Den 1536 768 404 1185 25 r1649Part2 r1649Part3
private theorem r1649S0N2708 : Budget r1649Packed 1649 r1649Den 0 2708 1306 := @join r1649Packed 1649 r1649Den 0 1536 1172 96 1210 r1649S0N1536 r1649S1536N1172
theorem r1649 : (∑ j : Row, |coeff 1649 j|) ≤ 8/10^11 :=
  close_row 1649 (p:=r1649Packed) (d:=r1649Den) (b:=1306) r1649Bits r1649Scale (by decide) r1649S0N2708
#print axioms r1649
end HopfSpec.MixedReport.FrozenRows.RowBatch
