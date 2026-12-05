import Round2uBatch1377P0
import Round2uBatch1377P1
import Round2uBatch1377P2
import Round2uBatch1377P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1377S0N1536 : Budget r1377Packed 1377 r1377Den 0 1536 435 := @join r1377Packed 1377 r1377Den 0 768 768 48 387 r1377Part0 r1377Part1
private theorem r1377S1536N1172 : Budget r1377Packed 1377 r1377Den 1536 1172 1411 := @join r1377Packed 1377 r1377Den 1536 768 404 1386 25 r1377Part2 r1377Part3
private theorem r1377S0N2708 : Budget r1377Packed 1377 r1377Den 0 2708 1846 := @join r1377Packed 1377 r1377Den 0 1536 1172 435 1411 r1377S0N1536 r1377S1536N1172
theorem r1377 : (∑ j : Row, |coeff 1377 j|) ≤ 8/10^11 :=
  close_row 1377 (p:=r1377Packed) (d:=r1377Den) (b:=1846) r1377Bits r1377Scale (by decide) r1377S0N2708
#print axioms r1377
end HopfSpec.MixedReport.FrozenRows.RowBatch
