import Round2uBatch0774P0
import Round2uBatch0774P1
import Round2uBatch0774P2
import Round2uBatch0774P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0774S0N1536 : Budget r0774Packed 774 r0774Den 0 1536 2344 := @join r0774Packed 774 r0774Den 0 768 768 65 2279 r0774Part0 r0774Part1
private theorem r0774S1536N1172 : Budget r0774Packed 774 r0774Den 1536 1172 2396 := @join r0774Packed 774 r0774Den 1536 768 404 2371 25 r0774Part2 r0774Part3
private theorem r0774S0N2708 : Budget r0774Packed 774 r0774Den 0 2708 4740 := @join r0774Packed 774 r0774Den 0 1536 1172 2344 2396 r0774S0N1536 r0774S1536N1172
theorem r0774 : (∑ j : Row, |coeff 774 j|) ≤ 8/10^11 :=
  close_row 774 (p:=r0774Packed) (d:=r0774Den) (b:=4740) r0774Bits r0774Scale (by decide) r0774S0N2708
#print axioms r0774
end HopfSpec.MixedReport.FrozenRows.RowBatch
