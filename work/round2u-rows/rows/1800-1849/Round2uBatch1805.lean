import Round2uBatch1805P0
import Round2uBatch1805P1
import Round2uBatch1805P2
import Round2uBatch1805P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1805S0N1536 : Budget r1805Packed 1805 r1805Den 0 1536 96 := @join r1805Packed 1805 r1805Den 0 768 768 48 48 r1805Part0 r1805Part1
private theorem r1805S1536N1172 : Budget r1805Packed 1805 r1805Den 1536 1172 895 := @join r1805Packed 1805 r1805Den 1536 768 404 870 25 r1805Part2 r1805Part3
private theorem r1805S0N2708 : Budget r1805Packed 1805 r1805Den 0 2708 991 := @join r1805Packed 1805 r1805Den 0 1536 1172 96 895 r1805S0N1536 r1805S1536N1172
theorem r1805 : (∑ j : Row, |coeff 1805 j|) ≤ 8/10^11 :=
  close_row 1805 (p:=r1805Packed) (d:=r1805Den) (b:=991) r1805Bits r1805Scale (by decide) r1805S0N2708
#print axioms r1805
end HopfSpec.MixedReport.FrozenRows.RowBatch
