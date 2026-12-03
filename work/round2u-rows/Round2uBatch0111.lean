import Round2uBatch0111P0
import Round2uBatch0111P1
import Round2uBatch0111P2
import Round2uBatch0111P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0111S0N1536 : Budget r0111Packed 111 r0111Den 0 1536 1433 := @join r0111Packed 111 r0111Den 0 768 768 664 769 r0111Part0 r0111Part1
private theorem r0111S1536N1172 : Budget r0111Packed 111 r0111Den 1536 1172 859 := @join r0111Packed 111 r0111Den 1536 768 404 834 25 r0111Part2 r0111Part3
private theorem r0111S0N2708 : Budget r0111Packed 111 r0111Den 0 2708 2292 := @join r0111Packed 111 r0111Den 0 1536 1172 1433 859 r0111S0N1536 r0111S1536N1172
theorem r0111 : (∑ j : Row, |coeff 111 j|) ≤ 8/10^11 :=
  close_row 111 (p:=r0111Packed) (d:=r0111Den) (b:=2292) r0111Bits r0111Scale (by decide) r0111S0N2708
#print axioms r0111
end HopfSpec.MixedReport.FrozenRows.RowBatch
