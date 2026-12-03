import Round2uBatch0499P0
import Round2uBatch0499P1
import Round2uBatch0499P2
import Round2uBatch0499P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0499S0N1536 : Budget r0499Packed 499 r0499Den 0 1536 1088 := @join r0499Packed 499 r0499Den 0 768 768 329 759 r0499Part0 r0499Part1
private theorem r0499S1536N1172 : Budget r0499Packed 499 r0499Den 1536 1172 836 := @join r0499Packed 499 r0499Den 1536 768 404 811 25 r0499Part2 r0499Part3
private theorem r0499S0N2708 : Budget r0499Packed 499 r0499Den 0 2708 1924 := @join r0499Packed 499 r0499Den 0 1536 1172 1088 836 r0499S0N1536 r0499S1536N1172
theorem r0499 : (∑ j : Row, |coeff 499 j|) ≤ 8/10^11 :=
  close_row 499 (p:=r0499Packed) (d:=r0499Den) (b:=1924) r0499Bits r0499Scale (by decide) r0499S0N2708
#print axioms r0499
end HopfSpec.MixedReport.FrozenRows.RowBatch
