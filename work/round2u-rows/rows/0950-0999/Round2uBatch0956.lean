import Round2uBatch0956P0
import Round2uBatch0956P1
import Round2uBatch0956P2
import Round2uBatch0956P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0956S0N1536 : Budget r0956Packed 956 r0956Den 0 1536 505 := @join r0956Packed 956 r0956Den 0 768 768 48 457 r0956Part0 r0956Part1
private theorem r0956S1536N1172 : Budget r0956Packed 956 r0956Den 1536 1172 614 := @join r0956Packed 956 r0956Den 1536 768 404 589 25 r0956Part2 r0956Part3
private theorem r0956S0N2708 : Budget r0956Packed 956 r0956Den 0 2708 1119 := @join r0956Packed 956 r0956Den 0 1536 1172 505 614 r0956S0N1536 r0956S1536N1172
theorem r0956 : (∑ j : Row, |coeff 956 j|) ≤ 8/10^11 :=
  close_row 956 (p:=r0956Packed) (d:=r0956Den) (b:=1119) r0956Bits r0956Scale (by decide) r0956S0N2708
#print axioms r0956
end HopfSpec.MixedReport.FrozenRows.RowBatch
