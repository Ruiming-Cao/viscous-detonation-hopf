import Round2uBatch1945P0
import Round2uBatch1945P1
import Round2uBatch1945P2
import Round2uBatch1945P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1945S0N1536 : Budget r1945Packed 1945 r1945Den 0 1536 96 := @join r1945Packed 1945 r1945Den 0 768 768 48 48 r1945Part0 r1945Part1
private theorem r1945S1536N1172 : Budget r1945Packed 1945 r1945Den 1536 1172 599 := @join r1945Packed 1945 r1945Den 1536 768 404 574 25 r1945Part2 r1945Part3
private theorem r1945S0N2708 : Budget r1945Packed 1945 r1945Den 0 2708 695 := @join r1945Packed 1945 r1945Den 0 1536 1172 96 599 r1945S0N1536 r1945S1536N1172
theorem r1945 : (∑ j : Row, |coeff 1945 j|) ≤ 8/10^11 :=
  close_row 1945 (p:=r1945Packed) (d:=r1945Den) (b:=695) r1945Bits r1945Scale (by decide) r1945S0N2708
#print axioms r1945
end HopfSpec.MixedReport.FrozenRows.RowBatch
