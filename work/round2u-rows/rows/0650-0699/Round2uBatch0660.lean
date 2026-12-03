import Round2uBatch0660P0
import Round2uBatch0660P1
import Round2uBatch0660P2
import Round2uBatch0660P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0660S0N1536 : Budget r0660Packed 660 r0660Den 0 1536 675 := @join r0660Packed 660 r0660Den 0 768 768 123 552 r0660Part0 r0660Part1
private theorem r0660S1536N1172 : Budget r0660Packed 660 r0660Den 1536 1172 652 := @join r0660Packed 660 r0660Den 1536 768 404 627 25 r0660Part2 r0660Part3
private theorem r0660S0N2708 : Budget r0660Packed 660 r0660Den 0 2708 1327 := @join r0660Packed 660 r0660Den 0 1536 1172 675 652 r0660S0N1536 r0660S1536N1172
theorem r0660 : (∑ j : Row, |coeff 660 j|) ≤ 8/10^11 :=
  close_row 660 (p:=r0660Packed) (d:=r0660Den) (b:=1327) r0660Bits r0660Scale (by decide) r0660S0N2708
#print axioms r0660
end HopfSpec.MixedReport.FrozenRows.RowBatch
