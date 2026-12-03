import Round2uBatch0445P0
import Round2uBatch0445P1
import Round2uBatch0445P2
import Round2uBatch0445P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0445S0N1536 : Budget r0445Packed 445 r0445Den 0 1536 1930 := @join r0445Packed 445 r0445Den 0 768 768 591 1339 r0445Part0 r0445Part1
private theorem r0445S1536N1172 : Budget r0445Packed 445 r0445Den 1536 1172 1427 := @join r0445Packed 445 r0445Den 1536 768 404 1402 25 r0445Part2 r0445Part3
private theorem r0445S0N2708 : Budget r0445Packed 445 r0445Den 0 2708 3357 := @join r0445Packed 445 r0445Den 0 1536 1172 1930 1427 r0445S0N1536 r0445S1536N1172
theorem r0445 : (∑ j : Row, |coeff 445 j|) ≤ 8/10^11 :=
  close_row 445 (p:=r0445Packed) (d:=r0445Den) (b:=3357) r0445Bits r0445Scale (by decide) r0445S0N2708
#print axioms r0445
end HopfSpec.MixedReport.FrozenRows.RowBatch
