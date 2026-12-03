import Round2uBatch0196P0
import Round2uBatch0196P1
import Round2uBatch0196P2
import Round2uBatch0196P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0196S0N1536 : Budget r0196Packed 196 r0196Den 0 1536 994 := @join r0196Packed 196 r0196Den 0 768 768 418 576 r0196Part0 r0196Part1
private theorem r0196S1536N1172 : Budget r0196Packed 196 r0196Den 1536 1172 582 := @join r0196Packed 196 r0196Den 1536 768 404 557 25 r0196Part2 r0196Part3
private theorem r0196S0N2708 : Budget r0196Packed 196 r0196Den 0 2708 1576 := @join r0196Packed 196 r0196Den 0 1536 1172 994 582 r0196S0N1536 r0196S1536N1172
theorem r0196 : (∑ j : Row, |coeff 196 j|) ≤ 8/10^11 :=
  close_row 196 (p:=r0196Packed) (d:=r0196Den) (b:=1576) r0196Bits r0196Scale (by decide) r0196S0N2708
#print axioms r0196
end HopfSpec.MixedReport.FrozenRows.RowBatch
