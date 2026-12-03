import Round2uBatch0377P0
import Round2uBatch0377P1
import Round2uBatch0377P2
import Round2uBatch0377P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0377S0N1536 : Budget r0377Packed 377 r0377Den 0 1536 2015 := @join r0377Packed 377 r0377Den 0 768 768 686 1329 r0377Part0 r0377Part1
private theorem r0377S1536N1172 : Budget r0377Packed 377 r0377Den 1536 1172 1352 := @join r0377Packed 377 r0377Den 1536 768 404 1327 25 r0377Part2 r0377Part3
private theorem r0377S0N2708 : Budget r0377Packed 377 r0377Den 0 2708 3367 := @join r0377Packed 377 r0377Den 0 1536 1172 2015 1352 r0377S0N1536 r0377S1536N1172
theorem r0377 : (∑ j : Row, |coeff 377 j|) ≤ 8/10^11 :=
  close_row 377 (p:=r0377Packed) (d:=r0377Den) (b:=3367) r0377Bits r0377Scale (by decide) r0377S0N2708
#print axioms r0377
end HopfSpec.MixedReport.FrozenRows.RowBatch
