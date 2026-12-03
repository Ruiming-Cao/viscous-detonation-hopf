import Round2uBatch0088P0
import Round2uBatch0088P1
import Round2uBatch0088P2
import Round2uBatch0088P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0088S0N1536 : Budget r0088Packed 88 r0088Den 0 1536 1094 := @join r0088Packed 88 r0088Den 0 768 768 489 605 r0088Part0 r0088Part1
private theorem r0088S1536N1172 : Budget r0088Packed 88 r0088Den 1536 1172 636 := @join r0088Packed 88 r0088Den 1536 768 404 611 25 r0088Part2 r0088Part3
private theorem r0088S0N2708 : Budget r0088Packed 88 r0088Den 0 2708 1730 := @join r0088Packed 88 r0088Den 0 1536 1172 1094 636 r0088S0N1536 r0088S1536N1172
theorem r0088 : (∑ j : Row, |coeff 88 j|) ≤ 8/10^11 :=
  close_row 88 (p:=r0088Packed) (d:=r0088Den) (b:=1730) r0088Bits r0088Scale (by decide) r0088S0N2708
#print axioms r0088
end HopfSpec.MixedReport.FrozenRows.RowBatch
