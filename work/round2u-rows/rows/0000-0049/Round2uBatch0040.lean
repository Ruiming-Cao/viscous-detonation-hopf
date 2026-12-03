import Round2uBatch0040P0
import Round2uBatch0040P1
import Round2uBatch0040P2
import Round2uBatch0040P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0040S0N1536 : Budget r0040Packed 40 r0040Den 0 1536 1091 := @join r0040Packed 40 r0040Den 0 768 768 519 572 r0040Part0 r0040Part1
private theorem r0040S1536N1172 : Budget r0040Packed 40 r0040Den 1536 1172 624 := @join r0040Packed 40 r0040Den 1536 768 404 599 25 r0040Part2 r0040Part3
private theorem r0040S0N2708 : Budget r0040Packed 40 r0040Den 0 2708 1715 := @join r0040Packed 40 r0040Den 0 1536 1172 1091 624 r0040S0N1536 r0040S1536N1172
theorem r0040 : (∑ j : Row, |coeff 40 j|) ≤ 8/10^11 :=
  close_row 40 (p:=r0040Packed) (d:=r0040Den) (b:=1715) r0040Bits r0040Scale (by decide) r0040S0N2708
#print axioms r0040
end HopfSpec.MixedReport.FrozenRows.RowBatch
