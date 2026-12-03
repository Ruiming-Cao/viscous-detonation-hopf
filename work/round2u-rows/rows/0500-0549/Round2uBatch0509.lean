import Round2uBatch0509P0
import Round2uBatch0509P1
import Round2uBatch0509P2
import Round2uBatch0509P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0509S0N1536 : Budget r0509Packed 509 r0509Den 0 1536 1899 := @join r0509Packed 509 r0509Den 0 768 768 486 1413 r0509Part0 r0509Part1
private theorem r0509S1536N1172 : Budget r0509Packed 509 r0509Den 1536 1172 1352 := @join r0509Packed 509 r0509Den 1536 768 404 1327 25 r0509Part2 r0509Part3
private theorem r0509S0N2708 : Budget r0509Packed 509 r0509Den 0 2708 3251 := @join r0509Packed 509 r0509Den 0 1536 1172 1899 1352 r0509S0N1536 r0509S1536N1172
theorem r0509 : (∑ j : Row, |coeff 509 j|) ≤ 8/10^11 :=
  close_row 509 (p:=r0509Packed) (d:=r0509Den) (b:=3251) r0509Bits r0509Scale (by decide) r0509S0N2708
#print axioms r0509
end HopfSpec.MixedReport.FrozenRows.RowBatch
