import Round2uBatch1473P0
import Round2uBatch1473P1
import Round2uBatch1473P2
import Round2uBatch1473P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1473S0N1536 : Budget r1473Packed 1473 r1473Den 0 1536 211 := @join r1473Packed 1473 r1473Den 0 768 768 48 163 r1473Part0 r1473Part1
private theorem r1473S1536N1172 : Budget r1473Packed 1473 r1473Den 1536 1172 1380 := @join r1473Packed 1473 r1473Den 1536 768 404 1355 25 r1473Part2 r1473Part3
private theorem r1473S0N2708 : Budget r1473Packed 1473 r1473Den 0 2708 1591 := @join r1473Packed 1473 r1473Den 0 1536 1172 211 1380 r1473S0N1536 r1473S1536N1172
theorem r1473 : (∑ j : Row, |coeff 1473 j|) ≤ 8/10^11 :=
  close_row 1473 (p:=r1473Packed) (d:=r1473Den) (b:=1591) r1473Bits r1473Scale (by decide) r1473S0N2708
#print axioms r1473
end HopfSpec.MixedReport.FrozenRows.RowBatch
