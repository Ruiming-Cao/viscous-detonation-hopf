import Round2uBatch1581P0
import Round2uBatch1581P1
import Round2uBatch1581P2
import Round2uBatch1581P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1581S0N1536 : Budget r1581Packed 1581 r1581Den 0 1536 96 := @join r1581Packed 1581 r1581Den 0 768 768 48 48 r1581Part0 r1581Part1
private theorem r1581S1536N1172 : Budget r1581Packed 1581 r1581Den 1536 1172 1298 := @join r1581Packed 1581 r1581Den 1536 768 404 1273 25 r1581Part2 r1581Part3
private theorem r1581S0N2708 : Budget r1581Packed 1581 r1581Den 0 2708 1394 := @join r1581Packed 1581 r1581Den 0 1536 1172 96 1298 r1581S0N1536 r1581S1536N1172
theorem r1581 : (∑ j : Row, |coeff 1581 j|) ≤ 8/10^11 :=
  close_row 1581 (p:=r1581Packed) (d:=r1581Den) (b:=1394) r1581Bits r1581Scale (by decide) r1581S0N2708
#print axioms r1581
end HopfSpec.MixedReport.FrozenRows.RowBatch
