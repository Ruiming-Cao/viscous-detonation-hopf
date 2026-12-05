import Round2uBatch1406P0
import Round2uBatch1406P1
import Round2uBatch1406P2
import Round2uBatch1406P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1406S0N1536 : Budget r1406Packed 1406 r1406Den 0 1536 531 := @join r1406Packed 1406 r1406Den 0 768 768 48 483 r1406Part0 r1406Part1
private theorem r1406S1536N1172 : Budget r1406Packed 1406 r1406Den 1536 1172 2275 := @join r1406Packed 1406 r1406Den 1536 768 404 2250 25 r1406Part2 r1406Part3
private theorem r1406S0N2708 : Budget r1406Packed 1406 r1406Den 0 2708 2806 := @join r1406Packed 1406 r1406Den 0 1536 1172 531 2275 r1406S0N1536 r1406S1536N1172
theorem r1406 : (∑ j : Row, |coeff 1406 j|) ≤ 8/10^11 :=
  close_row 1406 (p:=r1406Packed) (d:=r1406Den) (b:=2806) r1406Bits r1406Scale (by decide) r1406S0N2708
#print axioms r1406
end HopfSpec.MixedReport.FrozenRows.RowBatch
