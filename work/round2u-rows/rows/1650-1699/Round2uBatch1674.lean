import Round2uBatch1674P0
import Round2uBatch1674P1
import Round2uBatch1674P2
import Round2uBatch1674P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1674S0N1536 : Budget r1674Packed 1674 r1674Den 0 1536 96 := @join r1674Packed 1674 r1674Den 0 768 768 48 48 r1674Part0 r1674Part1
private theorem r1674S1536N1172 : Budget r1674Packed 1674 r1674Den 1536 1172 1934 := @join r1674Packed 1674 r1674Den 1536 768 404 1908 26 r1674Part2 r1674Part3
private theorem r1674S0N2708 : Budget r1674Packed 1674 r1674Den 0 2708 2030 := @join r1674Packed 1674 r1674Den 0 1536 1172 96 1934 r1674S0N1536 r1674S1536N1172
theorem r1674 : (∑ j : Row, |coeff 1674 j|) ≤ 8/10^11 :=
  close_row 1674 (p:=r1674Packed) (d:=r1674Den) (b:=2030) r1674Bits r1674Scale (by decide) r1674S0N2708
#print axioms r1674
end HopfSpec.MixedReport.FrozenRows.RowBatch
