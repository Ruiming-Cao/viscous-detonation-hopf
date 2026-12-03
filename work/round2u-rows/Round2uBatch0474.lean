import Round2uBatch0474P0
import Round2uBatch0474P1
import Round2uBatch0474P2
import Round2uBatch0474P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0474S0N1536 : Budget r0474Packed 474 r0474Den 0 1536 3323 := @join r0474Packed 474 r0474Den 0 768 768 932 2391 r0474Part0 r0474Part1
private theorem r0474S1536N1172 : Budget r0474Packed 474 r0474Den 1536 1172 2502 := @join r0474Packed 474 r0474Den 1536 768 404 2476 26 r0474Part2 r0474Part3
private theorem r0474S0N2708 : Budget r0474Packed 474 r0474Den 0 2708 5825 := @join r0474Packed 474 r0474Den 0 1536 1172 3323 2502 r0474S0N1536 r0474S1536N1172
theorem r0474 : (∑ j : Row, |coeff 474 j|) ≤ 8/10^11 :=
  close_row 474 (p:=r0474Packed) (d:=r0474Den) (b:=5825) r0474Bits r0474Scale (by decide) r0474S0N2708
#print axioms r0474
end HopfSpec.MixedReport.FrozenRows.RowBatch
