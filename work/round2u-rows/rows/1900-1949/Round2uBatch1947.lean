import Round2uBatch1947P0
import Round2uBatch1947P1
import Round2uBatch1947P2
import Round2uBatch1947P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1947S0N1536 : Budget r1947Packed 1947 r1947Den 0 1536 96 := @join r1947Packed 1947 r1947Den 0 768 768 48 48 r1947Part0 r1947Part1
private theorem r1947S1536N1172 : Budget r1947Packed 1947 r1947Den 1536 1172 379 := @join r1947Packed 1947 r1947Den 1536 768 404 354 25 r1947Part2 r1947Part3
private theorem r1947S0N2708 : Budget r1947Packed 1947 r1947Den 0 2708 475 := @join r1947Packed 1947 r1947Den 0 1536 1172 96 379 r1947S0N1536 r1947S1536N1172
theorem r1947 : (∑ j : Row, |coeff 1947 j|) ≤ 8/10^11 :=
  close_row 1947 (p:=r1947Packed) (d:=r1947Den) (b:=475) r1947Bits r1947Scale (by decide) r1947S0N2708
#print axioms r1947
end HopfSpec.MixedReport.FrozenRows.RowBatch
