import Round2uBatch1040P0
import Round2uBatch1040P1
import Round2uBatch1040P2
import Round2uBatch1040P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1040S0N1536 : Budget r1040Packed 1040 r1040Den 0 1536 459 := @join r1040Packed 1040 r1040Den 0 768 768 48 411 r1040Part0 r1040Part1
private theorem r1040S1536N1172 : Budget r1040Packed 1040 r1040Den 1536 1172 618 := @join r1040Packed 1040 r1040Den 1536 768 404 593 25 r1040Part2 r1040Part3
private theorem r1040S0N2708 : Budget r1040Packed 1040 r1040Den 0 2708 1077 := @join r1040Packed 1040 r1040Den 0 1536 1172 459 618 r1040S0N1536 r1040S1536N1172
theorem r1040 : (∑ j : Row, |coeff 1040 j|) ≤ 8/10^11 :=
  close_row 1040 (p:=r1040Packed) (d:=r1040Den) (b:=1077) r1040Bits r1040Scale (by decide) r1040S0N2708
#print axioms r1040
end HopfSpec.MixedReport.FrozenRows.RowBatch
