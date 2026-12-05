import Round2uBatch1067P0
import Round2uBatch1067P1
import Round2uBatch1067P2
import Round2uBatch1067P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1067S0N1536 : Budget r1067Packed 1067 r1067Den 0 1536 553 := @join r1067Packed 1067 r1067Den 0 768 768 48 505 r1067Part0 r1067Part1
private theorem r1067S1536N1172 : Budget r1067Packed 1067 r1067Den 1536 1172 799 := @join r1067Packed 1067 r1067Den 1536 768 404 774 25 r1067Part2 r1067Part3
private theorem r1067S0N2708 : Budget r1067Packed 1067 r1067Den 0 2708 1352 := @join r1067Packed 1067 r1067Den 0 1536 1172 553 799 r1067S0N1536 r1067S1536N1172
theorem r1067 : (∑ j : Row, |coeff 1067 j|) ≤ 8/10^11 :=
  close_row 1067 (p:=r1067Packed) (d:=r1067Den) (b:=1352) r1067Bits r1067Scale (by decide) r1067S0N2708
#print axioms r1067
end HopfSpec.MixedReport.FrozenRows.RowBatch
