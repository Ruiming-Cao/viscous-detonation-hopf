import Round2uBatch0147P0
import Round2uBatch0147P1
import Round2uBatch0147P2
import Round2uBatch0147P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0147S0N1536 : Budget r0147Packed 147 r0147Den 0 1536 1385 := @join r0147Packed 147 r0147Den 0 768 768 643 742 r0147Part0 r0147Part1
private theorem r0147S1536N1172 : Budget r0147Packed 147 r0147Den 1536 1172 758 := @join r0147Packed 147 r0147Den 1536 768 404 733 25 r0147Part2 r0147Part3
private theorem r0147S0N2708 : Budget r0147Packed 147 r0147Den 0 2708 2143 := @join r0147Packed 147 r0147Den 0 1536 1172 1385 758 r0147S0N1536 r0147S1536N1172
theorem r0147 : (∑ j : Row, |coeff 147 j|) ≤ 8/10^11 :=
  close_row 147 (p:=r0147Packed) (d:=r0147Den) (b:=2143) r0147Bits r0147Scale (by decide) r0147S0N2708
#print axioms r0147
end HopfSpec.MixedReport.FrozenRows.RowBatch
