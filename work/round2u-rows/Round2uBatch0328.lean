import Round2uBatch0328P0
import Round2uBatch0328P1
import Round2uBatch0328P2
import Round2uBatch0328P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0328S0N1536 : Budget r0328Packed 328 r0328Den 0 1536 925 := @join r0328Packed 328 r0328Den 0 768 768 337 588 r0328Part0 r0328Part1
private theorem r0328S1536N1172 : Budget r0328Packed 328 r0328Den 1536 1172 637 := @join r0328Packed 328 r0328Den 1536 768 404 612 25 r0328Part2 r0328Part3
private theorem r0328S0N2708 : Budget r0328Packed 328 r0328Den 0 2708 1562 := @join r0328Packed 328 r0328Den 0 1536 1172 925 637 r0328S0N1536 r0328S1536N1172
theorem r0328 : (∑ j : Row, |coeff 328 j|) ≤ 8/10^11 :=
  close_row 328 (p:=r0328Packed) (d:=r0328Den) (b:=1562) r0328Bits r0328Scale (by decide) r0328S0N2708
#print axioms r0328
end HopfSpec.MixedReport.FrozenRows.RowBatch
