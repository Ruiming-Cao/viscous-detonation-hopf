import Round2uBatch0795P0
import Round2uBatch0795P1
import Round2uBatch0795P2
import Round2uBatch0795P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0795S0N1536 : Budget r0795Packed 795 r0795Den 0 1536 830 := @join r0795Packed 795 r0795Den 0 768 768 49 781 r0795Part0 r0795Part1
private theorem r0795S1536N1172 : Budget r0795Packed 795 r0795Den 1536 1172 766 := @join r0795Packed 795 r0795Den 1536 768 404 741 25 r0795Part2 r0795Part3
private theorem r0795S0N2708 : Budget r0795Packed 795 r0795Den 0 2708 1596 := @join r0795Packed 795 r0795Den 0 1536 1172 830 766 r0795S0N1536 r0795S1536N1172
theorem r0795 : (∑ j : Row, |coeff 795 j|) ≤ 8/10^11 :=
  close_row 795 (p:=r0795Packed) (d:=r0795Den) (b:=1596) r0795Bits r0795Scale (by decide) r0795S0N2708
#print axioms r0795
end HopfSpec.MixedReport.FrozenRows.RowBatch
