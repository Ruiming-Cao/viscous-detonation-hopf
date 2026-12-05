import Round2uBatch0775P0
import Round2uBatch0775P1
import Round2uBatch0775P2
import Round2uBatch0775P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0775S0N1536 : Budget r0775Packed 775 r0775Den 0 1536 869 := @join r0775Packed 775 r0775Den 0 768 768 63 806 r0775Part0 r0775Part1
private theorem r0775S1536N1172 : Budget r0775Packed 775 r0775Den 1536 1172 792 := @join r0775Packed 775 r0775Den 1536 768 404 767 25 r0775Part2 r0775Part3
private theorem r0775S0N2708 : Budget r0775Packed 775 r0775Den 0 2708 1661 := @join r0775Packed 775 r0775Den 0 1536 1172 869 792 r0775S0N1536 r0775S1536N1172
theorem r0775 : (∑ j : Row, |coeff 775 j|) ≤ 8/10^11 :=
  close_row 775 (p:=r0775Packed) (d:=r0775Den) (b:=1661) r0775Bits r0775Scale (by decide) r0775S0N2708
#print axioms r0775
end HopfSpec.MixedReport.FrozenRows.RowBatch
