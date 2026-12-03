import Round2uBatch0264P0
import Round2uBatch0264P1
import Round2uBatch0264P2
import Round2uBatch0264P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0264S0N1536 : Budget r0264Packed 264 r0264Den 0 1536 957 := @join r0264Packed 264 r0264Den 0 768 768 382 575 r0264Part0 r0264Part1
private theorem r0264S1536N1172 : Budget r0264Packed 264 r0264Den 1536 1172 604 := @join r0264Packed 264 r0264Den 1536 768 404 579 25 r0264Part2 r0264Part3
private theorem r0264S0N2708 : Budget r0264Packed 264 r0264Den 0 2708 1561 := @join r0264Packed 264 r0264Den 0 1536 1172 957 604 r0264S0N1536 r0264S1536N1172
theorem r0264 : (∑ j : Row, |coeff 264 j|) ≤ 8/10^11 :=
  close_row 264 (p:=r0264Packed) (d:=r0264Den) (b:=1561) r0264Bits r0264Scale (by decide) r0264S0N2708
#print axioms r0264
end HopfSpec.MixedReport.FrozenRows.RowBatch
