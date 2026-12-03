import Round2uBatch0743P0
import Round2uBatch0743P1
import Round2uBatch0743P2
import Round2uBatch0743P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0743S0N1536 : Budget r0743Packed 743 r0743Den 0 1536 905 := @join r0743Packed 743 r0743Den 0 768 768 117 788 r0743Part0 r0743Part1
private theorem r0743S1536N1172 : Budget r0743Packed 743 r0743Den 1536 1172 766 := @join r0743Packed 743 r0743Den 1536 768 404 741 25 r0743Part2 r0743Part3
private theorem r0743S0N2708 : Budget r0743Packed 743 r0743Den 0 2708 1671 := @join r0743Packed 743 r0743Den 0 1536 1172 905 766 r0743S0N1536 r0743S1536N1172
theorem r0743 : (∑ j : Row, |coeff 743 j|) ≤ 8/10^11 :=
  close_row 743 (p:=r0743Packed) (d:=r0743Den) (b:=1671) r0743Bits r0743Scale (by decide) r0743S0N2708
#print axioms r0743
end HopfSpec.MixedReport.FrozenRows.RowBatch
