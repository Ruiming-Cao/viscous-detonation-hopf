import Round2uBatch0327P0
import Round2uBatch0327P1
import Round2uBatch0327P2
import Round2uBatch0327P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0327S0N1536 : Budget r0327Packed 327 r0327Den 0 1536 1180 := @join r0327Packed 327 r0327Den 0 768 768 489 691 r0327Part0 r0327Part1
private theorem r0327S1536N1172 : Budget r0327Packed 327 r0327Den 1536 1172 758 := @join r0327Packed 327 r0327Den 1536 768 404 733 25 r0327Part2 r0327Part3
private theorem r0327S0N2708 : Budget r0327Packed 327 r0327Den 0 2708 1938 := @join r0327Packed 327 r0327Den 0 1536 1172 1180 758 r0327S0N1536 r0327S1536N1172
theorem r0327 : (∑ j : Row, |coeff 327 j|) ≤ 8/10^11 :=
  close_row 327 (p:=r0327Packed) (d:=r0327Den) (b:=1938) r0327Bits r0327Scale (by decide) r0327S0N2708
#print axioms r0327
end HopfSpec.MixedReport.FrozenRows.RowBatch
