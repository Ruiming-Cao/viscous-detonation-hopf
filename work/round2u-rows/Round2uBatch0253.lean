import Round2uBatch0253P0
import Round2uBatch0253P1
import Round2uBatch0253P2
import Round2uBatch0253P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0253S0N1536 : Budget r0253Packed 253 r0253Den 0 1536 2198 := @join r0253Packed 253 r0253Den 0 768 768 876 1322 r0253Part0 r0253Part1
private theorem r0253S1536N1172 : Budget r0253Packed 253 r0253Den 1536 1172 1406 := @join r0253Packed 253 r0253Den 1536 768 404 1381 25 r0253Part2 r0253Part3
private theorem r0253S0N2708 : Budget r0253Packed 253 r0253Den 0 2708 3604 := @join r0253Packed 253 r0253Den 0 1536 1172 2198 1406 r0253S0N1536 r0253S1536N1172
theorem r0253 : (∑ j : Row, |coeff 253 j|) ≤ 8/10^11 :=
  close_row 253 (p:=r0253Packed) (d:=r0253Den) (b:=3604) r0253Bits r0253Scale (by decide) r0253S0N2708
#print axioms r0253
end HopfSpec.MixedReport.FrozenRows.RowBatch
