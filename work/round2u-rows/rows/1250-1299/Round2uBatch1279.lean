import Round2uBatch1279P0
import Round2uBatch1279P1
import Round2uBatch1279P2
import Round2uBatch1279P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1279S0N1536 : Budget r1279Packed 1279 r1279Den 0 1536 381 := @join r1279Packed 1279 r1279Den 0 768 768 48 333 r1279Part0 r1279Part1
private theorem r1279S1536N1172 : Budget r1279Packed 1279 r1279Den 1536 1172 830 := @join r1279Packed 1279 r1279Den 1536 768 404 805 25 r1279Part2 r1279Part3
private theorem r1279S0N2708 : Budget r1279Packed 1279 r1279Den 0 2708 1211 := @join r1279Packed 1279 r1279Den 0 1536 1172 381 830 r1279S0N1536 r1279S1536N1172
theorem r1279 : (∑ j : Row, |coeff 1279 j|) ≤ 8/10^11 :=
  close_row 1279 (p:=r1279Packed) (d:=r1279Den) (b:=1211) r1279Bits r1279Scale (by decide) r1279S0N2708
#print axioms r1279
end HopfSpec.MixedReport.FrozenRows.RowBatch
