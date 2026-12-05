import Round2uBatch1253P0
import Round2uBatch1253P1
import Round2uBatch1253P2
import Round2uBatch1253P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1253S0N1536 : Budget r1253Packed 1253 r1253Den 0 1536 653 := @join r1253Packed 1253 r1253Den 0 768 768 48 605 r1253Part0 r1253Part1
private theorem r1253S1536N1172 : Budget r1253Packed 1253 r1253Den 1536 1172 1408 := @join r1253Packed 1253 r1253Den 1536 768 404 1383 25 r1253Part2 r1253Part3
private theorem r1253S0N2708 : Budget r1253Packed 1253 r1253Den 0 2708 2061 := @join r1253Packed 1253 r1253Den 0 1536 1172 653 1408 r1253S0N1536 r1253S1536N1172
theorem r1253 : (∑ j : Row, |coeff 1253 j|) ≤ 8/10^11 :=
  close_row 1253 (p:=r1253Packed) (d:=r1253Den) (b:=2061) r1253Bits r1253Scale (by decide) r1253S0N2708
#print axioms r1253
end HopfSpec.MixedReport.FrozenRows.RowBatch
