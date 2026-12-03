import Round2uBatch0527P0
import Round2uBatch0527P1
import Round2uBatch0527P2
import Round2uBatch0527P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0527S0N1536 : Budget r0527Packed 527 r0527Den 0 1536 1068 := @join r0527Packed 527 r0527Den 0 768 768 304 764 r0527Part0 r0527Part1
private theorem r0527S1536N1172 : Budget r0527Packed 527 r0527Den 1536 1172 795 := @join r0527Packed 527 r0527Den 1536 768 404 770 25 r0527Part2 r0527Part3
private theorem r0527S0N2708 : Budget r0527Packed 527 r0527Den 0 2708 1863 := @join r0527Packed 527 r0527Den 0 1536 1172 1068 795 r0527S0N1536 r0527S1536N1172
theorem r0527 : (∑ j : Row, |coeff 527 j|) ≤ 8/10^11 :=
  close_row 527 (p:=r0527Packed) (d:=r0527Den) (b:=1863) r0527Bits r0527Scale (by decide) r0527S0N2708
#print axioms r0527
end HopfSpec.MixedReport.FrozenRows.RowBatch
