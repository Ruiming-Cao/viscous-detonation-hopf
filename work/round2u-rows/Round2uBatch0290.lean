import Round2uBatch0290P0
import Round2uBatch0290P1
import Round2uBatch0290P2
import Round2uBatch0290P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0290S0N1536 : Budget r0290Packed 290 r0290Den 0 1536 3868 := @join r0290Packed 290 r0290Den 0 768 768 1483 2385 r0290Part0 r0290Part1
private theorem r0290S1536N1172 : Budget r0290Packed 290 r0290Den 1536 1172 2255 := @join r0290Packed 290 r0290Den 1536 768 404 2229 26 r0290Part2 r0290Part3
private theorem r0290S0N2708 : Budget r0290Packed 290 r0290Den 0 2708 6123 := @join r0290Packed 290 r0290Den 0 1536 1172 3868 2255 r0290S0N1536 r0290S1536N1172
theorem r0290 : (∑ j : Row, |coeff 290 j|) ≤ 8/10^11 :=
  close_row 290 (p:=r0290Packed) (d:=r0290Den) (b:=6123) r0290Bits r0290Scale (by decide) r0290S0N2708
#print axioms r0290
end HopfSpec.MixedReport.FrozenRows.RowBatch
