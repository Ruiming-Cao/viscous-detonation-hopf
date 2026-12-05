import Round2uBatch1775P0
import Round2uBatch1775P1
import Round2uBatch1775P2
import Round2uBatch1775P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1775S0N1536 : Budget r1775Packed 1775 r1775Den 0 1536 96 := @join r1775Packed 1775 r1775Den 0 768 768 48 48 r1775Part0 r1775Part1
private theorem r1775S1536N1172 : Budget r1775Packed 1775 r1775Den 1536 1172 604 := @join r1775Packed 1775 r1775Den 1536 768 404 579 25 r1775Part2 r1775Part3
private theorem r1775S0N2708 : Budget r1775Packed 1775 r1775Den 0 2708 700 := @join r1775Packed 1775 r1775Den 0 1536 1172 96 604 r1775S0N1536 r1775S1536N1172
theorem r1775 : (∑ j : Row, |coeff 1775 j|) ≤ 8/10^11 :=
  close_row 1775 (p:=r1775Packed) (d:=r1775Den) (b:=700) r1775Bits r1775Scale (by decide) r1775S0N2708
#print axioms r1775
end HopfSpec.MixedReport.FrozenRows.RowBatch
