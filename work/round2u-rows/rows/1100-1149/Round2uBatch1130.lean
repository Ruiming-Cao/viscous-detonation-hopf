import Round2uBatch1130P0
import Round2uBatch1130P1
import Round2uBatch1130P2
import Round2uBatch1130P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1130S0N1536 : Budget r1130Packed 1130 r1130Den 0 1536 1459 := @join r1130Packed 1130 r1130Den 0 768 768 48 1411 r1130Part0 r1130Part1
private theorem r1130S1536N1172 : Budget r1130Packed 1130 r1130Den 1536 1172 2499 := @join r1130Packed 1130 r1130Den 1536 768 404 2474 25 r1130Part2 r1130Part3
private theorem r1130S0N2708 : Budget r1130Packed 1130 r1130Den 0 2708 3958 := @join r1130Packed 1130 r1130Den 0 1536 1172 1459 2499 r1130S0N1536 r1130S1536N1172
theorem r1130 : (∑ j : Row, |coeff 1130 j|) ≤ 8/10^11 :=
  close_row 1130 (p:=r1130Packed) (d:=r1130Den) (b:=3958) r1130Bits r1130Scale (by decide) r1130S0N2708
#print axioms r1130
end HopfSpec.MixedReport.FrozenRows.RowBatch
