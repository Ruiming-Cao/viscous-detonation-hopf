import Round2uBatch1951P0
import Round2uBatch1951P1
import Round2uBatch1951P2
import Round2uBatch1951P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1951S0N1536 : Budget r1951Packed 1951 r1951Den 0 1536 96 := @join r1951Packed 1951 r1951Den 0 768 768 48 48 r1951Part0 r1951Part1
private theorem r1951S1536N1172 : Budget r1951Packed 1951 r1951Den 1536 1172 355 := @join r1951Packed 1951 r1951Den 1536 768 404 330 25 r1951Part2 r1951Part3
private theorem r1951S0N2708 : Budget r1951Packed 1951 r1951Den 0 2708 451 := @join r1951Packed 1951 r1951Den 0 1536 1172 96 355 r1951S0N1536 r1951S1536N1172
theorem r1951 : (∑ j : Row, |coeff 1951 j|) ≤ 8/10^11 :=
  close_row 1951 (p:=r1951Packed) (d:=r1951Den) (b:=451) r1951Bits r1951Scale (by decide) r1951S0N2708
#print axioms r1951
end HopfSpec.MixedReport.FrozenRows.RowBatch
