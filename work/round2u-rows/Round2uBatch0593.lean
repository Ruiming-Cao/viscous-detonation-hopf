import Round2uBatch0593P0
import Round2uBatch0593P1
import Round2uBatch0593P2
import Round2uBatch0593P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0593S0N1536 : Budget r0593Packed 593 r0593Den 0 1536 1640 := @join r0593Packed 593 r0593Den 0 768 768 359 1281 r0593Part0 r0593Part1
private theorem r0593S1536N1172 : Budget r0593Packed 593 r0593Den 1536 1172 1410 := @join r0593Packed 593 r0593Den 1536 768 404 1385 25 r0593Part2 r0593Part3
private theorem r0593S0N2708 : Budget r0593Packed 593 r0593Den 0 2708 3050 := @join r0593Packed 593 r0593Den 0 1536 1172 1640 1410 r0593S0N1536 r0593S1536N1172
theorem r0593 : (∑ j : Row, |coeff 593 j|) ≤ 8/10^11 :=
  close_row 593 (p:=r0593Packed) (d:=r0593Den) (b:=3050) r0593Bits r0593Scale (by decide) r0593S0N2708
#print axioms r0593
end HopfSpec.MixedReport.FrozenRows.RowBatch
