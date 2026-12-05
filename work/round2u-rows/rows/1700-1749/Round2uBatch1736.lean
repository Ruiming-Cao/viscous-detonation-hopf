import Round2uBatch1736P0
import Round2uBatch1736P1
import Round2uBatch1736P2
import Round2uBatch1736P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1736S0N1536 : Budget r1736Packed 1736 r1736Den 0 1536 96 := @join r1736Packed 1736 r1736Den 0 768 768 48 48 r1736Part0 r1736Part1
private theorem r1736S1536N1172 : Budget r1736Packed 1736 r1736Den 1536 1172 470 := @join r1736Packed 1736 r1736Den 1536 768 404 445 25 r1736Part2 r1736Part3
private theorem r1736S0N2708 : Budget r1736Packed 1736 r1736Den 0 2708 566 := @join r1736Packed 1736 r1736Den 0 1536 1172 96 470 r1736S0N1536 r1736S1536N1172
theorem r1736 : (∑ j : Row, |coeff 1736 j|) ≤ 8/10^11 :=
  close_row 1736 (p:=r1736Packed) (d:=r1736Den) (b:=566) r1736Bits r1736Scale (by decide) r1736S0N2708
#print axioms r1736
end HopfSpec.MixedReport.FrozenRows.RowBatch
