import Round2uBatch2077P0
import Round2uBatch2077P1
import Round2uBatch2077P2
import Round2uBatch2077P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2077S0N1536 : Budget r2077Packed 2077 r2077Den 0 1536 96 := @join r2077Packed 2077 r2077Den 0 768 768 48 48 r2077Part0 r2077Part1
private theorem r2077S1536N1172 : Budget r2077Packed 2077 r2077Den 1536 1172 297 := @join r2077Packed 2077 r2077Den 1536 768 404 272 25 r2077Part2 r2077Part3
private theorem r2077S0N2708 : Budget r2077Packed 2077 r2077Den 0 2708 393 := @join r2077Packed 2077 r2077Den 0 1536 1172 96 297 r2077S0N1536 r2077S1536N1172
theorem r2077 : (∑ j : Row, |coeff 2077 j|) ≤ 8/10^11 :=
  close_row 2077 (p:=r2077Packed) (d:=r2077Den) (b:=393) r2077Bits r2077Scale (by decide) r2077S0N2708
#print axioms r2077
end HopfSpec.MixedReport.FrozenRows.RowBatch
