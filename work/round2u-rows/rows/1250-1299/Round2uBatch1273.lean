import Round2uBatch1273P0
import Round2uBatch1273P1
import Round2uBatch1273P2
import Round2uBatch1273P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1273S0N1536 : Budget r1273Packed 1273 r1273Den 0 1536 570 := @join r1273Packed 1273 r1273Den 0 768 768 48 522 r1273Part0 r1273Part1
private theorem r1273S1536N1172 : Budget r1273Packed 1273 r1273Den 1536 1172 1312 := @join r1273Packed 1273 r1273Den 1536 768 404 1287 25 r1273Part2 r1273Part3
private theorem r1273S0N2708 : Budget r1273Packed 1273 r1273Den 0 2708 1882 := @join r1273Packed 1273 r1273Den 0 1536 1172 570 1312 r1273S0N1536 r1273S1536N1172
theorem r1273 : (∑ j : Row, |coeff 1273 j|) ≤ 8/10^11 :=
  close_row 1273 (p:=r1273Packed) (d:=r1273Den) (b:=1882) r1273Bits r1273Scale (by decide) r1273S0N2708
#print axioms r1273
end HopfSpec.MixedReport.FrozenRows.RowBatch
