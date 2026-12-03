import Round2uBatch0420P0
import Round2uBatch0420P1
import Round2uBatch0420P2
import Round2uBatch0420P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0420S0N1536 : Budget r0420Packed 420 r0420Den 0 1536 846 := @join r0420Packed 420 r0420Den 0 768 768 281 565 r0420Part0 r0420Part1
private theorem r0420S1536N1172 : Budget r0420Packed 420 r0420Den 1536 1172 643 := @join r0420Packed 420 r0420Den 1536 768 404 618 25 r0420Part2 r0420Part3
private theorem r0420S0N2708 : Budget r0420Packed 420 r0420Den 0 2708 1489 := @join r0420Packed 420 r0420Den 0 1536 1172 846 643 r0420S0N1536 r0420S1536N1172
theorem r0420 : (∑ j : Row, |coeff 420 j|) ≤ 8/10^11 :=
  close_row 420 (p:=r0420Packed) (d:=r0420Den) (b:=1489) r0420Bits r0420Scale (by decide) r0420S0N2708
#print axioms r0420
end HopfSpec.MixedReport.FrozenRows.RowBatch
