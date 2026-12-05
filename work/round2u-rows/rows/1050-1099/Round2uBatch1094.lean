import Round2uBatch1094P0
import Round2uBatch1094P1
import Round2uBatch1094P2
import Round2uBatch1094P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1094S0N1536 : Budget r1094Packed 1094 r1094Den 0 1536 1507 := @join r1094Packed 1094 r1094Den 0 768 768 48 1459 r1094Part0 r1094Part1
private theorem r1094S1536N1172 : Budget r1094Packed 1094 r1094Den 1536 1172 2494 := @join r1094Packed 1094 r1094Den 1536 768 404 2469 25 r1094Part2 r1094Part3
private theorem r1094S0N2708 : Budget r1094Packed 1094 r1094Den 0 2708 4001 := @join r1094Packed 1094 r1094Den 0 1536 1172 1507 2494 r1094S0N1536 r1094S1536N1172
theorem r1094 : (∑ j : Row, |coeff 1094 j|) ≤ 8/10^11 :=
  close_row 1094 (p:=r1094Packed) (d:=r1094Den) (b:=4001) r1094Bits r1094Scale (by decide) r1094S0N2708
#print axioms r1094
end HopfSpec.MixedReport.FrozenRows.RowBatch
