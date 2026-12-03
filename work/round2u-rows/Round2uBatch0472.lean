import Round2uBatch0472P0
import Round2uBatch0472P1
import Round2uBatch0472P2
import Round2uBatch0472P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0472S0N1536 : Budget r0472Packed 472 r0472Den 0 1536 837 := @join r0472Packed 472 r0472Den 0 768 768 247 590 r0472Part0 r0472Part1
private theorem r0472S1536N1172 : Budget r0472Packed 472 r0472Den 1536 1172 635 := @join r0472Packed 472 r0472Den 1536 768 404 610 25 r0472Part2 r0472Part3
private theorem r0472S0N2708 : Budget r0472Packed 472 r0472Den 0 2708 1472 := @join r0472Packed 472 r0472Den 0 1536 1172 837 635 r0472S0N1536 r0472S1536N1172
theorem r0472 : (∑ j : Row, |coeff 472 j|) ≤ 8/10^11 :=
  close_row 472 (p:=r0472Packed) (d:=r0472Den) (b:=1472) r0472Bits r0472Scale (by decide) r0472S0N2708
#print axioms r0472
end HopfSpec.MixedReport.FrozenRows.RowBatch
