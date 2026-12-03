import Round2uBatch0168P0
import Round2uBatch0168P1
import Round2uBatch0168P2
import Round2uBatch0168P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0168S0N1536 : Budget r0168Packed 168 r0168Den 0 1536 1026 := @join r0168Packed 168 r0168Den 0 768 768 433 593 r0168Part0 r0168Part1
private theorem r0168S1536N1172 : Budget r0168Packed 168 r0168Den 1536 1172 600 := @join r0168Packed 168 r0168Den 1536 768 404 575 25 r0168Part2 r0168Part3
private theorem r0168S0N2708 : Budget r0168Packed 168 r0168Den 0 2708 1626 := @join r0168Packed 168 r0168Den 0 1536 1172 1026 600 r0168S0N1536 r0168S1536N1172
theorem r0168 : (∑ j : Row, |coeff 168 j|) ≤ 8/10^11 :=
  close_row 168 (p:=r0168Packed) (d:=r0168Den) (b:=1626) r0168Bits r0168Scale (by decide) r0168S0N2708
#print axioms r0168
end HopfSpec.MixedReport.FrozenRows.RowBatch
