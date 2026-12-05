import Round2uBatch1941P0
import Round2uBatch1941P1
import Round2uBatch1941P2
import Round2uBatch1941P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1941S0N1536 : Budget r1941Packed 1941 r1941Den 0 1536 96 := @join r1941Packed 1941 r1941Den 0 768 768 48 48 r1941Part0 r1941Part1
private theorem r1941S1536N1172 : Budget r1941Packed 1941 r1941Den 1536 1172 591 := @join r1941Packed 1941 r1941Den 1536 768 404 566 25 r1941Part2 r1941Part3
private theorem r1941S0N2708 : Budget r1941Packed 1941 r1941Den 0 2708 687 := @join r1941Packed 1941 r1941Den 0 1536 1172 96 591 r1941S0N1536 r1941S1536N1172
theorem r1941 : (∑ j : Row, |coeff 1941 j|) ≤ 8/10^11 :=
  close_row 1941 (p:=r1941Packed) (d:=r1941Den) (b:=687) r1941Bits r1941Scale (by decide) r1941S0N2708
#print axioms r1941
end HopfSpec.MixedReport.FrozenRows.RowBatch
