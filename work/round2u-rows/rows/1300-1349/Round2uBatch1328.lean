import Round2uBatch1328P0
import Round2uBatch1328P1
import Round2uBatch1328P2
import Round2uBatch1328P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1328S0N1536 : Budget r1328Packed 1328 r1328Den 0 1536 261 := @join r1328Packed 1328 r1328Den 0 768 768 48 213 r1328Part0 r1328Part1
private theorem r1328S1536N1172 : Budget r1328Packed 1328 r1328Den 1536 1172 592 := @join r1328Packed 1328 r1328Den 1536 768 404 567 25 r1328Part2 r1328Part3
private theorem r1328S0N2708 : Budget r1328Packed 1328 r1328Den 0 2708 853 := @join r1328Packed 1328 r1328Den 0 1536 1172 261 592 r1328S0N1536 r1328S1536N1172
theorem r1328 : (∑ j : Row, |coeff 1328 j|) ≤ 8/10^11 :=
  close_row 1328 (p:=r1328Packed) (d:=r1328Den) (b:=853) r1328Bits r1328Scale (by decide) r1328S0N2708
#print axioms r1328
end HopfSpec.MixedReport.FrozenRows.RowBatch
