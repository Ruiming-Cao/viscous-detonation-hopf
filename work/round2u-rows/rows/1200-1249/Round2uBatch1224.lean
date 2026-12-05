import Round2uBatch1224P0
import Round2uBatch1224P1
import Round2uBatch1224P2
import Round2uBatch1224P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1224S0N1536 : Budget r1224Packed 1224 r1224Den 0 1536 342 := @join r1224Packed 1224 r1224Den 0 768 768 48 294 r1224Part0 r1224Part1
private theorem r1224S1536N1172 : Budget r1224Packed 1224 r1224Den 1536 1172 606 := @join r1224Packed 1224 r1224Den 1536 768 404 581 25 r1224Part2 r1224Part3
private theorem r1224S0N2708 : Budget r1224Packed 1224 r1224Den 0 2708 948 := @join r1224Packed 1224 r1224Den 0 1536 1172 342 606 r1224S0N1536 r1224S1536N1172
theorem r1224 : (∑ j : Row, |coeff 1224 j|) ≤ 8/10^11 :=
  close_row 1224 (p:=r1224Packed) (d:=r1224Den) (b:=948) r1224Bits r1224Scale (by decide) r1224S0N2708
#print axioms r1224
end HopfSpec.MixedReport.FrozenRows.RowBatch
