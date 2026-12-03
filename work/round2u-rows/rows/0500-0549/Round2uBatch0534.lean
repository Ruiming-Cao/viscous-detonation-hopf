import Round2uBatch0534P0
import Round2uBatch0534P1
import Round2uBatch0534P2
import Round2uBatch0534P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0534S0N1536 : Budget r0534Packed 534 r0534Den 0 1536 3067 := @join r0534Packed 534 r0534Den 0 768 768 758 2309 r0534Part0 r0534Part1
private theorem r0534S1536N1172 : Budget r0534Packed 534 r0534Den 1536 1172 2363 := @join r0534Packed 534 r0534Den 1536 768 404 2338 25 r0534Part2 r0534Part3
private theorem r0534S0N2708 : Budget r0534Packed 534 r0534Den 0 2708 5430 := @join r0534Packed 534 r0534Den 0 1536 1172 3067 2363 r0534S0N1536 r0534S1536N1172
theorem r0534 : (∑ j : Row, |coeff 534 j|) ≤ 8/10^11 :=
  close_row 534 (p:=r0534Packed) (d:=r0534Den) (b:=5430) r0534Bits r0534Scale (by decide) r0534S0N2708
#print axioms r0534
end HopfSpec.MixedReport.FrozenRows.RowBatch
