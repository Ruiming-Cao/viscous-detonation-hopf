import Round2uBatch0573P0
import Round2uBatch0573P1
import Round2uBatch0573P2
import Round2uBatch0573P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0573S0N1536 : Budget r0573Packed 573 r0573Den 0 1536 1733 := @join r0573Packed 573 r0573Den 0 768 768 387 1346 r0573Part0 r0573Part1
private theorem r0573S1536N1172 : Budget r0573Packed 573 r0573Den 1536 1172 1269 := @join r0573Packed 573 r0573Den 1536 768 404 1244 25 r0573Part2 r0573Part3
private theorem r0573S0N2708 : Budget r0573Packed 573 r0573Den 0 2708 3002 := @join r0573Packed 573 r0573Den 0 1536 1172 1733 1269 r0573S0N1536 r0573S1536N1172
theorem r0573 : (∑ j : Row, |coeff 573 j|) ≤ 8/10^11 :=
  close_row 573 (p:=r0573Packed) (d:=r0573Den) (b:=3002) r0573Bits r0573Scale (by decide) r0573S0N2708
#print axioms r0573
end HopfSpec.MixedReport.FrozenRows.RowBatch
