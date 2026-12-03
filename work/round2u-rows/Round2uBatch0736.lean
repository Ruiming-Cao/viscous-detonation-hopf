import Round2uBatch0736P0
import Round2uBatch0736P1
import Round2uBatch0736P2
import Round2uBatch0736P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0736S0N1536 : Budget r0736Packed 736 r0736Den 0 1536 647 := @join r0736Packed 736 r0736Den 0 768 768 78 569 r0736Part0 r0736Part1
private theorem r0736S1536N1172 : Budget r0736Packed 736 r0736Den 1536 1172 630 := @join r0736Packed 736 r0736Den 1536 768 404 605 25 r0736Part2 r0736Part3
private theorem r0736S0N2708 : Budget r0736Packed 736 r0736Den 0 2708 1277 := @join r0736Packed 736 r0736Den 0 1536 1172 647 630 r0736S0N1536 r0736S1536N1172
theorem r0736 : (∑ j : Row, |coeff 736 j|) ≤ 8/10^11 :=
  close_row 736 (p:=r0736Packed) (d:=r0736Den) (b:=1277) r0736Bits r0736Scale (by decide) r0736S0N2708
#print axioms r0736
end HopfSpec.MixedReport.FrozenRows.RowBatch
