import Round2uBatch1842P0
import Round2uBatch1842P1
import Round2uBatch1842P2
import Round2uBatch1842P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1842S0N1536 : Budget r1842Packed 1842 r1842Den 0 1536 96 := @join r1842Packed 1842 r1842Den 0 768 768 48 48 r1842Part0 r1842Part1
private theorem r1842S1536N1172 : Budget r1842Packed 1842 r1842Den 1536 1172 1383 := @join r1842Packed 1842 r1842Den 1536 768 404 1356 27 r1842Part2 r1842Part3
private theorem r1842S0N2708 : Budget r1842Packed 1842 r1842Den 0 2708 1479 := @join r1842Packed 1842 r1842Den 0 1536 1172 96 1383 r1842S0N1536 r1842S1536N1172
theorem r1842 : (∑ j : Row, |coeff 1842 j|) ≤ 8/10^11 :=
  close_row 1842 (p:=r1842Packed) (d:=r1842Den) (b:=1479) r1842Bits r1842Scale (by decide) r1842S0N2708
#print axioms r1842
end HopfSpec.MixedReport.FrozenRows.RowBatch
