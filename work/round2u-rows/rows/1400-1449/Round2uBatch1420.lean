import Round2uBatch1420P0
import Round2uBatch1420P1
import Round2uBatch1420P2
import Round2uBatch1420P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1420S0N1536 : Budget r1420Packed 1420 r1420Den 0 1536 190 := @join r1420Packed 1420 r1420Den 0 768 768 48 142 r1420Part0 r1420Part1
private theorem r1420S1536N1172 : Budget r1420Packed 1420 r1420Den 1536 1172 618 := @join r1420Packed 1420 r1420Den 1536 768 404 593 25 r1420Part2 r1420Part3
private theorem r1420S0N2708 : Budget r1420Packed 1420 r1420Den 0 2708 808 := @join r1420Packed 1420 r1420Den 0 1536 1172 190 618 r1420S0N1536 r1420S1536N1172
theorem r1420 : (∑ j : Row, |coeff 1420 j|) ≤ 8/10^11 :=
  close_row 1420 (p:=r1420Packed) (d:=r1420Den) (b:=808) r1420Bits r1420Scale (by decide) r1420S0N2708
#print axioms r1420
end HopfSpec.MixedReport.FrozenRows.RowBatch
