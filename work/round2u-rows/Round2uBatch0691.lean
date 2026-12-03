import Round2uBatch0691P0
import Round2uBatch0691P1
import Round2uBatch0691P2
import Round2uBatch0691P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0691S0N1536 : Budget r0691Packed 691 r0691Den 0 1536 884 := @join r0691Packed 691 r0691Den 0 768 768 163 721 r0691Part0 r0691Part1
private theorem r0691S1536N1172 : Budget r0691Packed 691 r0691Den 1536 1172 813 := @join r0691Packed 691 r0691Den 1536 768 404 788 25 r0691Part2 r0691Part3
private theorem r0691S0N2708 : Budget r0691Packed 691 r0691Den 0 2708 1697 := @join r0691Packed 691 r0691Den 0 1536 1172 884 813 r0691S0N1536 r0691S1536N1172
theorem r0691 : (∑ j : Row, |coeff 691 j|) ≤ 8/10^11 :=
  close_row 691 (p:=r0691Packed) (d:=r0691Den) (b:=1697) r0691Bits r0691Scale (by decide) r0691S0N2708
#print axioms r0691
end HopfSpec.MixedReport.FrozenRows.RowBatch
