import Round2uBatch1811P0
import Round2uBatch1811P1
import Round2uBatch1811P2
import Round2uBatch1811P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1811S0N1536 : Budget r1811Packed 1811 r1811Den 0 1536 96 := @join r1811Packed 1811 r1811Den 0 768 768 48 48 r1811Part0 r1811Part1
private theorem r1811S1536N1172 : Budget r1811Packed 1811 r1811Den 1536 1172 541 := @join r1811Packed 1811 r1811Den 1536 768 404 516 25 r1811Part2 r1811Part3
private theorem r1811S0N2708 : Budget r1811Packed 1811 r1811Den 0 2708 637 := @join r1811Packed 1811 r1811Den 0 1536 1172 96 541 r1811S0N1536 r1811S1536N1172
theorem r1811 : (∑ j : Row, |coeff 1811 j|) ≤ 8/10^11 :=
  close_row 1811 (p:=r1811Packed) (d:=r1811Den) (b:=637) r1811Bits r1811Scale (by decide) r1811S0N2708
#print axioms r1811
end HopfSpec.MixedReport.FrozenRows.RowBatch
