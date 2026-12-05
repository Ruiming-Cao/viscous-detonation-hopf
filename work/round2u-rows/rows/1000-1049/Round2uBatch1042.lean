import Round2uBatch1042P0
import Round2uBatch1042P1
import Round2uBatch1042P2
import Round2uBatch1042P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1042S0N1536 : Budget r1042Packed 1042 r1042Den 0 1536 1658 := @join r1042Packed 1042 r1042Den 0 768 768 48 1610 r1042Part0 r1042Part1
private theorem r1042S1536N1172 : Budget r1042Packed 1042 r1042Den 1536 1172 2375 := @join r1042Packed 1042 r1042Den 1536 768 404 2350 25 r1042Part2 r1042Part3
private theorem r1042S0N2708 : Budget r1042Packed 1042 r1042Den 0 2708 4033 := @join r1042Packed 1042 r1042Den 0 1536 1172 1658 2375 r1042S0N1536 r1042S1536N1172
theorem r1042 : (∑ j : Row, |coeff 1042 j|) ≤ 8/10^11 :=
  close_row 1042 (p:=r1042Packed) (d:=r1042Den) (b:=4033) r1042Bits r1042Scale (by decide) r1042S0N2708
#print axioms r1042
end HopfSpec.MixedReport.FrozenRows.RowBatch
