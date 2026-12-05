import Round2uBatch1108P0
import Round2uBatch1108P1
import Round2uBatch1108P2
import Round2uBatch1108P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1108S0N1536 : Budget r1108Packed 1108 r1108Den 0 1536 399 := @join r1108Packed 1108 r1108Den 0 768 768 48 351 r1108Part0 r1108Part1
private theorem r1108S1536N1172 : Budget r1108Packed 1108 r1108Den 1536 1172 581 := @join r1108Packed 1108 r1108Den 1536 768 404 556 25 r1108Part2 r1108Part3
private theorem r1108S0N2708 : Budget r1108Packed 1108 r1108Den 0 2708 980 := @join r1108Packed 1108 r1108Den 0 1536 1172 399 581 r1108S0N1536 r1108S1536N1172
theorem r1108 : (∑ j : Row, |coeff 1108 j|) ≤ 8/10^11 :=
  close_row 1108 (p:=r1108Packed) (d:=r1108Den) (b:=980) r1108Bits r1108Scale (by decide) r1108S0N2708
#print axioms r1108
end HopfSpec.MixedReport.FrozenRows.RowBatch
