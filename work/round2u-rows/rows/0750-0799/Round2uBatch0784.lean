import Round2uBatch0784P0
import Round2uBatch0784P1
import Round2uBatch0784P2
import Round2uBatch0784P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0784S0N1536 : Budget r0784Packed 784 r0784Den 0 1536 628 := @join r0784Packed 784 r0784Den 0 768 768 48 580 r0784Part0 r0784Part1
private theorem r0784S1536N1172 : Budget r0784Packed 784 r0784Den 1536 1172 631 := @join r0784Packed 784 r0784Den 1536 768 404 606 25 r0784Part2 r0784Part3
private theorem r0784S0N2708 : Budget r0784Packed 784 r0784Den 0 2708 1259 := @join r0784Packed 784 r0784Den 0 1536 1172 628 631 r0784S0N1536 r0784S1536N1172
theorem r0784 : (∑ j : Row, |coeff 784 j|) ≤ 8/10^11 :=
  close_row 784 (p:=r0784Packed) (d:=r0784Den) (b:=1259) r0784Bits r0784Scale (by decide) r0784S0N2708
#print axioms r0784
end HopfSpec.MixedReport.FrozenRows.RowBatch
