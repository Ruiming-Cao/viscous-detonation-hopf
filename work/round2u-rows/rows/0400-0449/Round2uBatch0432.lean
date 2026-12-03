import Round2uBatch0432P0
import Round2uBatch0432P1
import Round2uBatch0432P2
import Round2uBatch0432P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0432S0N1536 : Budget r0432Packed 432 r0432Den 0 1536 850 := @join r0432Packed 432 r0432Den 0 768 768 273 577 r0432Part0 r0432Part1
private theorem r0432S1536N1172 : Budget r0432Packed 432 r0432Den 1536 1172 612 := @join r0432Packed 432 r0432Den 1536 768 404 587 25 r0432Part2 r0432Part3
private theorem r0432S0N2708 : Budget r0432Packed 432 r0432Den 0 2708 1462 := @join r0432Packed 432 r0432Den 0 1536 1172 850 612 r0432S0N1536 r0432S1536N1172
theorem r0432 : (∑ j : Row, |coeff 432 j|) ≤ 8/10^11 :=
  close_row 432 (p:=r0432Packed) (d:=r0432Den) (b:=1462) r0432Bits r0432Scale (by decide) r0432S0N2708
#print axioms r0432
end HopfSpec.MixedReport.FrozenRows.RowBatch
