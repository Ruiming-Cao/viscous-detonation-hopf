import Round2uBatch0477P0
import Round2uBatch0477P1
import Round2uBatch0477P2
import Round2uBatch0477P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0477S0N1536 : Budget r0477Packed 477 r0477Den 0 1536 1951 := @join r0477Packed 477 r0477Den 0 768 768 536 1415 r0477Part0 r0477Part1
private theorem r0477S1536N1172 : Budget r0477Packed 477 r0477Den 1536 1172 1376 := @join r0477Packed 477 r0477Den 1536 768 404 1351 25 r0477Part2 r0477Part3
private theorem r0477S0N2708 : Budget r0477Packed 477 r0477Den 0 2708 3327 := @join r0477Packed 477 r0477Den 0 1536 1172 1951 1376 r0477S0N1536 r0477S1536N1172
theorem r0477 : (∑ j : Row, |coeff 477 j|) ≤ 8/10^11 :=
  close_row 477 (p:=r0477Packed) (d:=r0477Den) (b:=3327) r0477Bits r0477Scale (by decide) r0477S0N2708
#print axioms r0477
end HopfSpec.MixedReport.FrozenRows.RowBatch
