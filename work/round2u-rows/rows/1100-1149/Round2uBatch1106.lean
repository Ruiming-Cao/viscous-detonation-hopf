import Round2uBatch1106P0
import Round2uBatch1106P1
import Round2uBatch1106P2
import Round2uBatch1106P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1106S0N1536 : Budget r1106Packed 1106 r1106Den 0 1536 1315 := @join r1106Packed 1106 r1106Den 0 768 768 48 1267 r1106Part0 r1106Part1
private theorem r1106S1536N1172 : Budget r1106Packed 1106 r1106Den 1536 1172 2496 := @join r1106Packed 1106 r1106Den 1536 768 404 2471 25 r1106Part2 r1106Part3
private theorem r1106S0N2708 : Budget r1106Packed 1106 r1106Den 0 2708 3811 := @join r1106Packed 1106 r1106Den 0 1536 1172 1315 2496 r1106S0N1536 r1106S1536N1172
theorem r1106 : (∑ j : Row, |coeff 1106 j|) ≤ 8/10^11 :=
  close_row 1106 (p:=r1106Packed) (d:=r1106Den) (b:=3811) r1106Bits r1106Scale (by decide) r1106S0N2708
#print axioms r1106
end HopfSpec.MixedReport.FrozenRows.RowBatch
