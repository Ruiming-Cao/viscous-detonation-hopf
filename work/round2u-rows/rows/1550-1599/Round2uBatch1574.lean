import Round2uBatch1574P0
import Round2uBatch1574P1
import Round2uBatch1574P2
import Round2uBatch1574P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1574S0N1536 : Budget r1574Packed 1574 r1574Den 0 1536 96 := @join r1574Packed 1574 r1574Den 0 768 768 48 48 r1574Part0 r1574Part1
private theorem r1574S1536N1172 : Budget r1574Packed 1574 r1574Den 1536 1172 2158 := @join r1574Packed 1574 r1574Den 1536 768 404 2133 25 r1574Part2 r1574Part3
private theorem r1574S0N2708 : Budget r1574Packed 1574 r1574Den 0 2708 2254 := @join r1574Packed 1574 r1574Den 0 1536 1172 96 2158 r1574S0N1536 r1574S1536N1172
theorem r1574 : (∑ j : Row, |coeff 1574 j|) ≤ 8/10^11 :=
  close_row 1574 (p:=r1574Packed) (d:=r1574Den) (b:=2254) r1574Bits r1574Scale (by decide) r1574S0N2708
#print axioms r1574
end HopfSpec.MixedReport.FrozenRows.RowBatch
