import Round2uBatch0198P0
import Round2uBatch0198P1
import Round2uBatch0198P2
import Round2uBatch0198P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0198S0N1536 : Budget r0198Packed 198 r0198Den 0 1536 4154 := @join r0198Packed 198 r0198Den 0 768 768 1783 2371 r0198Part0 r0198Part1
private theorem r0198S1536N1172 : Budget r0198Packed 198 r0198Den 1536 1172 2353 := @join r0198Packed 198 r0198Den 1536 768 404 2327 26 r0198Part2 r0198Part3
private theorem r0198S0N2708 : Budget r0198Packed 198 r0198Den 0 2708 6507 := @join r0198Packed 198 r0198Den 0 1536 1172 4154 2353 r0198S0N1536 r0198S1536N1172
theorem r0198 : (∑ j : Row, |coeff 198 j|) ≤ 8/10^11 :=
  close_row 198 (p:=r0198Packed) (d:=r0198Den) (b:=6507) r0198Bits r0198Scale (by decide) r0198S0N2708
#print axioms r0198
end HopfSpec.MixedReport.FrozenRows.RowBatch
