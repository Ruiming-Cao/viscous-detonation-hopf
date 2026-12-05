import Round2uBatch1474P0
import Round2uBatch1474P1
import Round2uBatch1474P2
import Round2uBatch1474P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1474S0N1536 : Budget r1474Packed 1474 r1474Den 0 1536 308 := @join r1474Packed 1474 r1474Den 0 768 768 48 260 r1474Part0 r1474Part1
private theorem r1474S1536N1172 : Budget r1474Packed 1474 r1474Den 1536 1172 2399 := @join r1474Packed 1474 r1474Den 1536 768 404 2374 25 r1474Part2 r1474Part3
private theorem r1474S0N2708 : Budget r1474Packed 1474 r1474Den 0 2708 2707 := @join r1474Packed 1474 r1474Den 0 1536 1172 308 2399 r1474S0N1536 r1474S1536N1172
theorem r1474 : (∑ j : Row, |coeff 1474 j|) ≤ 8/10^11 :=
  close_row 1474 (p:=r1474Packed) (d:=r1474Den) (b:=2707) r1474Bits r1474Scale (by decide) r1474S0N2708
#print axioms r1474
end HopfSpec.MixedReport.FrozenRows.RowBatch
