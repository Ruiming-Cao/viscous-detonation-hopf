import Round2uBatch0289P0
import Round2uBatch0289P1
import Round2uBatch0289P2
import Round2uBatch0289P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0289S0N1536 : Budget r0289Packed 289 r0289Den 0 1536 2202 := @join r0289Packed 289 r0289Den 0 768 768 823 1379 r0289Part0 r0289Part1
private theorem r0289S1536N1172 : Budget r0289Packed 289 r0289Den 1536 1172 1391 := @join r0289Packed 289 r0289Den 1536 768 404 1366 25 r0289Part2 r0289Part3
private theorem r0289S0N2708 : Budget r0289Packed 289 r0289Den 0 2708 3593 := @join r0289Packed 289 r0289Den 0 1536 1172 2202 1391 r0289S0N1536 r0289S1536N1172
theorem r0289 : (∑ j : Row, |coeff 289 j|) ≤ 8/10^11 :=
  close_row 289 (p:=r0289Packed) (d:=r0289Den) (b:=3593) r0289Bits r0289Scale (by decide) r0289S0N2708
#print axioms r0289
end HopfSpec.MixedReport.FrozenRows.RowBatch
