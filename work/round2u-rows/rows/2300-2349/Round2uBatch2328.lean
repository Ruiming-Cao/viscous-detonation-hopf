import Round2uBatch2328P0
import Round2uBatch2328P1
import Round2uBatch2328P2
import Round2uBatch2328P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2328S0N1536 : Budget r2328Packed 2328 r2328Den 0 1536 96 := @join r2328Packed 2328 r2328Den 0 768 768 48 48 r2328Part0 r2328Part1
private theorem r2328S1536N1172 : Budget r2328Packed 2328 r2328Den 1536 1172 171 := @join r2328Packed 2328 r2328Den 1536 768 404 48 123 r2328Part2 r2328Part3
private theorem r2328S0N2708 : Budget r2328Packed 2328 r2328Den 0 2708 267 := @join r2328Packed 2328 r2328Den 0 1536 1172 96 171 r2328S0N1536 r2328S1536N1172
theorem r2328 : (∑ j : Row, |coeff 2328 j|) ≤ 8/10^11 :=
  close_row 2328 (p:=r2328Packed) (d:=r2328Den) (b:=267) r2328Bits r2328Scale (by decide) r2328S0N2708
#print axioms r2328
end HopfSpec.MixedReport.FrozenRows.RowBatch
