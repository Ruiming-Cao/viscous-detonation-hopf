import Round2uBatch0148P0
import Round2uBatch0148P1
import Round2uBatch0148P2
import Round2uBatch0148P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0148S0N1536 : Budget r0148Packed 148 r0148Den 0 1536 1033 := @join r0148Packed 148 r0148Den 0 768 768 447 586 r0148Part0 r0148Part1
private theorem r0148S1536N1172 : Budget r0148Packed 148 r0148Den 1536 1172 588 := @join r0148Packed 148 r0148Den 1536 768 404 563 25 r0148Part2 r0148Part3
private theorem r0148S0N2708 : Budget r0148Packed 148 r0148Den 0 2708 1621 := @join r0148Packed 148 r0148Den 0 1536 1172 1033 588 r0148S0N1536 r0148S1536N1172
theorem r0148 : (∑ j : Row, |coeff 148 j|) ≤ 8/10^11 :=
  close_row 148 (p:=r0148Packed) (d:=r0148Den) (b:=1621) r0148Bits r0148Scale (by decide) r0148S0N2708
#print axioms r0148
end HopfSpec.MixedReport.FrozenRows.RowBatch
