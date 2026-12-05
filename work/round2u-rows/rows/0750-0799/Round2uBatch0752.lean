import Round2uBatch0752P0
import Round2uBatch0752P1
import Round2uBatch0752P2
import Round2uBatch0752P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0752S0N1536 : Budget r0752Packed 752 r0752Den 0 1536 647 := @join r0752Packed 752 r0752Den 0 768 768 66 581 r0752Part0 r0752Part1
private theorem r0752S1536N1172 : Budget r0752Packed 752 r0752Den 1536 1172 625 := @join r0752Packed 752 r0752Den 1536 768 404 600 25 r0752Part2 r0752Part3
private theorem r0752S0N2708 : Budget r0752Packed 752 r0752Den 0 2708 1272 := @join r0752Packed 752 r0752Den 0 1536 1172 647 625 r0752S0N1536 r0752S1536N1172
theorem r0752 : (∑ j : Row, |coeff 752 j|) ≤ 8/10^11 :=
  close_row 752 (p:=r0752Packed) (d:=r0752Den) (b:=1272) r0752Bits r0752Scale (by decide) r0752S0N2708
#print axioms r0752
end HopfSpec.MixedReport.FrozenRows.RowBatch
