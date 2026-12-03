import Round2uBatch0132P0
import Round2uBatch0132P1
import Round2uBatch0132P2
import Round2uBatch0132P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0132S0N1536 : Budget r0132Packed 132 r0132Den 0 1536 1032 := @join r0132Packed 132 r0132Den 0 768 768 459 573 r0132Part0 r0132Part1
private theorem r0132S1536N1172 : Budget r0132Packed 132 r0132Den 1536 1172 591 := @join r0132Packed 132 r0132Den 1536 768 404 566 25 r0132Part2 r0132Part3
private theorem r0132S0N2708 : Budget r0132Packed 132 r0132Den 0 2708 1623 := @join r0132Packed 132 r0132Den 0 1536 1172 1032 591 r0132S0N1536 r0132S1536N1172
theorem r0132 : (∑ j : Row, |coeff 132 j|) ≤ 8/10^11 :=
  close_row 132 (p:=r0132Packed) (d:=r0132Den) (b:=1623) r0132Bits r0132Scale (by decide) r0132S0N2708
#print axioms r0132
end HopfSpec.MixedReport.FrozenRows.RowBatch
