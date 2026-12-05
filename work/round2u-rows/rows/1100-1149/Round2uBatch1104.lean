import Round2uBatch1104P0
import Round2uBatch1104P1
import Round2uBatch1104P2
import Round2uBatch1104P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1104S0N1536 : Budget r1104Packed 1104 r1104Den 0 1536 452 := @join r1104Packed 1104 r1104Den 0 768 768 48 404 r1104Part0 r1104Part1
private theorem r1104S1536N1172 : Budget r1104Packed 1104 r1104Den 1536 1172 600 := @join r1104Packed 1104 r1104Den 1536 768 404 575 25 r1104Part2 r1104Part3
private theorem r1104S0N2708 : Budget r1104Packed 1104 r1104Den 0 2708 1052 := @join r1104Packed 1104 r1104Den 0 1536 1172 452 600 r1104S0N1536 r1104S1536N1172
theorem r1104 : (∑ j : Row, |coeff 1104 j|) ≤ 8/10^11 :=
  close_row 1104 (p:=r1104Packed) (d:=r1104Den) (b:=1052) r1104Bits r1104Scale (by decide) r1104S0N2708
#print axioms r1104
end HopfSpec.MixedReport.FrozenRows.RowBatch
