import Round2uBatch0569P0
import Round2uBatch0569P1
import Round2uBatch0569P2
import Round2uBatch0569P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0569S0N1536 : Budget r0569Packed 569 r0569Den 0 1536 1698 := @join r0569Packed 569 r0569Den 0 768 768 397 1301 r0569Part0 r0569Part1
private theorem r0569S1536N1172 : Budget r0569Packed 569 r0569Den 1536 1172 1400 := @join r0569Packed 569 r0569Den 1536 768 404 1375 25 r0569Part2 r0569Part3
private theorem r0569S0N2708 : Budget r0569Packed 569 r0569Den 0 2708 3098 := @join r0569Packed 569 r0569Den 0 1536 1172 1698 1400 r0569S0N1536 r0569S1536N1172
theorem r0569 : (∑ j : Row, |coeff 569 j|) ≤ 8/10^11 :=
  close_row 569 (p:=r0569Packed) (d:=r0569Den) (b:=3098) r0569Bits r0569Scale (by decide) r0569S0N2708
#print axioms r0569
end HopfSpec.MixedReport.FrozenRows.RowBatch
