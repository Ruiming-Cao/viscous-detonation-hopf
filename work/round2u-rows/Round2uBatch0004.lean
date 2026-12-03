import Round2uBatch0004P0
import Round2uBatch0004P1
import Round2uBatch0004P2
import Round2uBatch0004P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0004S0N1536 : Budget r0004Packed 4 r0004Den 0 1536 1113 := @join r0004Packed 4 r0004Den 0 768 768 527 586 r0004Part0 r0004Part1
private theorem r0004S1536N1172 : Budget r0004Packed 4 r0004Den 1536 1172 632 := @join r0004Packed 4 r0004Den 1536 768 404 607 25 r0004Part2 r0004Part3
private theorem r0004S0N2708 : Budget r0004Packed 4 r0004Den 0 2708 1745 := @join r0004Packed 4 r0004Den 0 1536 1172 1113 632 r0004S0N1536 r0004S1536N1172
theorem r0004 : (∑ j : Row, |coeff 4 j|) ≤ 8/10^11 :=
  close_row 4 (p:=r0004Packed) (d:=r0004Den) (b:=1745) r0004Bits r0004Scale (by decide) r0004S0N2708
#print axioms r0004
end HopfSpec.MixedReport.FrozenRows.RowBatch
