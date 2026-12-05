import Round2uBatch1355P0
import Round2uBatch1355P1
import Round2uBatch1355P2
import Round2uBatch1355P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1355S0N1536 : Budget r1355Packed 1355 r1355Den 0 1536 318 := @join r1355Packed 1355 r1355Den 0 768 768 48 270 r1355Part0 r1355Part1
private theorem r1355S1536N1172 : Budget r1355Packed 1355 r1355Den 1536 1172 779 := @join r1355Packed 1355 r1355Den 1536 768 404 754 25 r1355Part2 r1355Part3
private theorem r1355S0N2708 : Budget r1355Packed 1355 r1355Den 0 2708 1097 := @join r1355Packed 1355 r1355Den 0 1536 1172 318 779 r1355S0N1536 r1355S1536N1172
theorem r1355 : (∑ j : Row, |coeff 1355 j|) ≤ 8/10^11 :=
  close_row 1355 (p:=r1355Packed) (d:=r1355Den) (b:=1097) r1355Bits r1355Scale (by decide) r1355S0N2708
#print axioms r1355
end HopfSpec.MixedReport.FrozenRows.RowBatch
