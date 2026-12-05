import Round2uBatch1077P0
import Round2uBatch1077P1
import Round2uBatch1077P2
import Round2uBatch1077P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1077S0N1536 : Budget r1077Packed 1077 r1077Den 0 1536 867 := @join r1077Packed 1077 r1077Den 0 768 768 48 819 r1077Part0 r1077Part1
private theorem r1077S1536N1172 : Budget r1077Packed 1077 r1077Den 1536 1172 1364 := @join r1077Packed 1077 r1077Den 1536 768 404 1339 25 r1077Part2 r1077Part3
private theorem r1077S0N2708 : Budget r1077Packed 1077 r1077Den 0 2708 2231 := @join r1077Packed 1077 r1077Den 0 1536 1172 867 1364 r1077S0N1536 r1077S1536N1172
theorem r1077 : (∑ j : Row, |coeff 1077 j|) ≤ 8/10^11 :=
  close_row 1077 (p:=r1077Packed) (d:=r1077Den) (b:=2231) r1077Bits r1077Scale (by decide) r1077S0N2708
#print axioms r1077
end HopfSpec.MixedReport.FrozenRows.RowBatch
