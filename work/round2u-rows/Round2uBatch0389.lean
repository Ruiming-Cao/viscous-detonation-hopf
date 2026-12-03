import Round2uBatch0389P0
import Round2uBatch0389P1
import Round2uBatch0389P2
import Round2uBatch0389P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0389S0N1536 : Budget r0389Packed 389 r0389Den 0 1536 2034 := @join r0389Packed 389 r0389Den 0 768 768 672 1362 r0389Part0 r0389Part1
private theorem r0389S1536N1172 : Budget r0389Packed 389 r0389Den 1536 1172 1352 := @join r0389Packed 389 r0389Den 1536 768 404 1327 25 r0389Part2 r0389Part3
private theorem r0389S0N2708 : Budget r0389Packed 389 r0389Den 0 2708 3386 := @join r0389Packed 389 r0389Den 0 1536 1172 2034 1352 r0389S0N1536 r0389S1536N1172
theorem r0389 : (∑ j : Row, |coeff 389 j|) ≤ 8/10^11 :=
  close_row 389 (p:=r0389Packed) (d:=r0389Den) (b:=3386) r0389Bits r0389Scale (by decide) r0389S0N2708
#print axioms r0389
end HopfSpec.MixedReport.FrozenRows.RowBatch
