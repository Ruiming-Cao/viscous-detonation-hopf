import Round2uBatch0003P0
import Round2uBatch0003P1
import Round2uBatch0003P2
import Round2uBatch0003P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0003S0N1536 : Budget r0003Packed 3 r0003Den 0 1536 3191 := @join r0003Packed 3 r0003Den 0 768 768 1533 1658 r0003Part0 r0003Part1
private theorem r0003S1536N1172 : Budget r0003Packed 3 r0003Den 1536 1172 1665 := @join r0003Packed 3 r0003Den 1536 768 404 1640 25 r0003Part2 r0003Part3
private theorem r0003S0N2708 : Budget r0003Packed 3 r0003Den 0 2708 4856 := @join r0003Packed 3 r0003Den 0 1536 1172 3191 1665 r0003S0N1536 r0003S1536N1172
theorem r0003 : (∑ j : Row, |coeff 3 j|) ≤ 8/10^11 :=
  close_row 3 (p:=r0003Packed) (d:=r0003Den) (b:=4856) r0003Bits r0003Scale (by decide) r0003S0N2708
#print axioms r0003
end HopfSpec.MixedReport.FrozenRows.RowBatch
