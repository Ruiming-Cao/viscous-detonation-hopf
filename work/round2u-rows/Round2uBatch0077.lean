import Round2uBatch0077P0
import Round2uBatch0077P1
import Round2uBatch0077P2
import Round2uBatch0077P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0077S0N1536 : Budget r0077Packed 77 r0077Den 0 1536 2503 := @join r0077Packed 77 r0077Den 0 768 768 1152 1351 r0077Part0 r0077Part1
private theorem r0077S1536N1172 : Budget r0077Packed 77 r0077Den 1536 1172 1421 := @join r0077Packed 77 r0077Den 1536 768 404 1396 25 r0077Part2 r0077Part3
private theorem r0077S0N2708 : Budget r0077Packed 77 r0077Den 0 2708 3924 := @join r0077Packed 77 r0077Den 0 1536 1172 2503 1421 r0077S0N1536 r0077S1536N1172
theorem r0077 : (∑ j : Row, |coeff 77 j|) ≤ 8/10^11 :=
  close_row 77 (p:=r0077Packed) (d:=r0077Den) (b:=3924) r0077Bits r0077Scale (by decide) r0077S0N2708
#print axioms r0077
end HopfSpec.MixedReport.FrozenRows.RowBatch
