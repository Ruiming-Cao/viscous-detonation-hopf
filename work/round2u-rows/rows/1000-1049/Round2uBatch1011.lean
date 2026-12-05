import Round2uBatch1011P0
import Round2uBatch1011P1
import Round2uBatch1011P2
import Round2uBatch1011P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1011S0N1536 : Budget r1011Packed 1011 r1011Den 0 1536 627 := @join r1011Packed 1011 r1011Den 0 768 768 48 579 r1011Part0 r1011Part1
private theorem r1011S1536N1172 : Budget r1011Packed 1011 r1011Den 1536 1172 814 := @join r1011Packed 1011 r1011Den 1536 768 404 789 25 r1011Part2 r1011Part3
private theorem r1011S0N2708 : Budget r1011Packed 1011 r1011Den 0 2708 1441 := @join r1011Packed 1011 r1011Den 0 1536 1172 627 814 r1011S0N1536 r1011S1536N1172
theorem r1011 : (∑ j : Row, |coeff 1011 j|) ≤ 8/10^11 :=
  close_row 1011 (p:=r1011Packed) (d:=r1011Den) (b:=1441) r1011Bits r1011Scale (by decide) r1011S0N2708
#print axioms r1011
end HopfSpec.MixedReport.FrozenRows.RowBatch
