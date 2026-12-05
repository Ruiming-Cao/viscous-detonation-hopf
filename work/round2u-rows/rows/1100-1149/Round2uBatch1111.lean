import Round2uBatch1111P0
import Round2uBatch1111P1
import Round2uBatch1111P2
import Round2uBatch1111P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1111S0N1536 : Budget r1111Packed 1111 r1111Den 0 1536 557 := @join r1111Packed 1111 r1111Den 0 768 768 48 509 r1111Part0 r1111Part1
private theorem r1111S1536N1172 : Budget r1111Packed 1111 r1111Den 1536 1172 796 := @join r1111Packed 1111 r1111Den 1536 768 404 771 25 r1111Part2 r1111Part3
private theorem r1111S0N2708 : Budget r1111Packed 1111 r1111Den 0 2708 1353 := @join r1111Packed 1111 r1111Den 0 1536 1172 557 796 r1111S0N1536 r1111S1536N1172
theorem r1111 : (∑ j : Row, |coeff 1111 j|) ≤ 8/10^11 :=
  close_row 1111 (p:=r1111Packed) (d:=r1111Den) (b:=1353) r1111Bits r1111Scale (by decide) r1111S0N2708
#print axioms r1111
end HopfSpec.MixedReport.FrozenRows.RowBatch
