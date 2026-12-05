import Round2uBatch1573P0
import Round2uBatch1573P1
import Round2uBatch1573P2
import Round2uBatch1573P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1573S0N1536 : Budget r1573Packed 1573 r1573Den 0 1536 96 := @join r1573Packed 1573 r1573Den 0 768 768 48 48 r1573Part0 r1573Part1
private theorem r1573S1536N1172 : Budget r1573Packed 1573 r1573Den 1536 1172 1364 := @join r1573Packed 1573 r1573Den 1536 768 404 1339 25 r1573Part2 r1573Part3
private theorem r1573S0N2708 : Budget r1573Packed 1573 r1573Den 0 2708 1460 := @join r1573Packed 1573 r1573Den 0 1536 1172 96 1364 r1573S0N1536 r1573S1536N1172
theorem r1573 : (∑ j : Row, |coeff 1573 j|) ≤ 8/10^11 :=
  close_row 1573 (p:=r1573Packed) (d:=r1573Den) (b:=1460) r1573Bits r1573Scale (by decide) r1573S0N2708
#print axioms r1573
end HopfSpec.MixedReport.FrozenRows.RowBatch
