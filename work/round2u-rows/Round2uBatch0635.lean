import Round2uBatch0635P0
import Round2uBatch0635P1
import Round2uBatch0635P2
import Round2uBatch0635P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0635S0N1536 : Budget r0635Packed 635 r0635Den 0 1536 1011 := @join r0635Packed 635 r0635Den 0 768 768 207 804 r0635Part0 r0635Part1
private theorem r0635S1536N1172 : Budget r0635Packed 635 r0635Den 1536 1172 818 := @join r0635Packed 635 r0635Den 1536 768 404 793 25 r0635Part2 r0635Part3
private theorem r0635S0N2708 : Budget r0635Packed 635 r0635Den 0 2708 1829 := @join r0635Packed 635 r0635Den 0 1536 1172 1011 818 r0635S0N1536 r0635S1536N1172
theorem r0635 : (∑ j : Row, |coeff 635 j|) ≤ 8/10^11 :=
  close_row 635 (p:=r0635Packed) (d:=r0635Den) (b:=1829) r0635Bits r0635Scale (by decide) r0635S0N2708
#print axioms r0635
end HopfSpec.MixedReport.FrozenRows.RowBatch
