import Round2uBatch1549P0
import Round2uBatch1549P1
import Round2uBatch1549P2
import Round2uBatch1549P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1549S0N1536 : Budget r1549Packed 1549 r1549Den 0 1536 97 := @join r1549Packed 1549 r1549Den 0 768 768 48 49 r1549Part0 r1549Part1
private theorem r1549S1536N1172 : Budget r1549Packed 1549 r1549Den 1536 1172 1434 := @join r1549Packed 1549 r1549Den 1536 768 404 1409 25 r1549Part2 r1549Part3
private theorem r1549S0N2708 : Budget r1549Packed 1549 r1549Den 0 2708 1531 := @join r1549Packed 1549 r1549Den 0 1536 1172 97 1434 r1549S0N1536 r1549S1536N1172
theorem r1549 : (∑ j : Row, |coeff 1549 j|) ≤ 8/10^11 :=
  close_row 1549 (p:=r1549Packed) (d:=r1549Den) (b:=1531) r1549Bits r1549Scale (by decide) r1549S0N2708
#print axioms r1549
end HopfSpec.MixedReport.FrozenRows.RowBatch
