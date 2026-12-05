import Round2uBatch1743P0
import Round2uBatch1743P1
import Round2uBatch1743P2
import Round2uBatch1743P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1743S0N1536 : Budget r1743Packed 1743 r1743Den 0 1536 96 := @join r1743Packed 1743 r1743Den 0 768 768 48 48 r1743Part0 r1743Part1
private theorem r1743S1536N1172 : Budget r1743Packed 1743 r1743Den 1536 1172 643 := @join r1743Packed 1743 r1743Den 1536 768 404 618 25 r1743Part2 r1743Part3
private theorem r1743S0N2708 : Budget r1743Packed 1743 r1743Den 0 2708 739 := @join r1743Packed 1743 r1743Den 0 1536 1172 96 643 r1743S0N1536 r1743S1536N1172
theorem r1743 : (∑ j : Row, |coeff 1743 j|) ≤ 8/10^11 :=
  close_row 1743 (p:=r1743Packed) (d:=r1743Den) (b:=739) r1743Bits r1743Scale (by decide) r1743S0N2708
#print axioms r1743
end HopfSpec.MixedReport.FrozenRows.RowBatch
