import Round2uBatch0827P0
import Round2uBatch0827P1
import Round2uBatch0827P2
import Round2uBatch0827P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0827S0N1536 : Budget r0827Packed 827 r0827Den 0 1536 786 := @join r0827Packed 827 r0827Den 0 768 768 48 738 r0827Part0 r0827Part1
private theorem r0827S1536N1172 : Budget r0827Packed 827 r0827Den 1536 1172 841 := @join r0827Packed 827 r0827Den 1536 768 404 816 25 r0827Part2 r0827Part3
private theorem r0827S0N2708 : Budget r0827Packed 827 r0827Den 0 2708 1627 := @join r0827Packed 827 r0827Den 0 1536 1172 786 841 r0827S0N1536 r0827S1536N1172
theorem r0827 : (∑ j : Row, |coeff 827 j|) ≤ 8/10^11 :=
  close_row 827 (p:=r0827Packed) (d:=r0827Den) (b:=1627) r0827Bits r0827Scale (by decide) r0827S0N2708
#print axioms r0827
end HopfSpec.MixedReport.FrozenRows.RowBatch
