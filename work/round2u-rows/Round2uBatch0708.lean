import Round2uBatch0708P0
import Round2uBatch0708P1
import Round2uBatch0708P2
import Round2uBatch0708P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0708S0N1536 : Budget r0708Packed 708 r0708Den 0 1536 673 := @join r0708Packed 708 r0708Den 0 768 768 92 581 r0708Part0 r0708Part1
private theorem r0708S1536N1172 : Budget r0708Packed 708 r0708Den 1536 1172 636 := @join r0708Packed 708 r0708Den 1536 768 404 611 25 r0708Part2 r0708Part3
private theorem r0708S0N2708 : Budget r0708Packed 708 r0708Den 0 2708 1309 := @join r0708Packed 708 r0708Den 0 1536 1172 673 636 r0708S0N1536 r0708S1536N1172
theorem r0708 : (∑ j : Row, |coeff 708 j|) ≤ 8/10^11 :=
  close_row 708 (p:=r0708Packed) (d:=r0708Den) (b:=1309) r0708Bits r0708Scale (by decide) r0708S0N2708
#print axioms r0708
end HopfSpec.MixedReport.FrozenRows.RowBatch
