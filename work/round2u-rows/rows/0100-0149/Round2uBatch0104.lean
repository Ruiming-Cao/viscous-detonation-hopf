import Round2uBatch0104P0
import Round2uBatch0104P1
import Round2uBatch0104P2
import Round2uBatch0104P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0104S0N1536 : Budget r0104Packed 104 r0104Den 0 1536 1060 := @join r0104Packed 104 r0104Den 0 768 768 478 582 r0104Part0 r0104Part1
private theorem r0104S1536N1172 : Budget r0104Packed 104 r0104Den 1536 1172 614 := @join r0104Packed 104 r0104Den 1536 768 404 589 25 r0104Part2 r0104Part3
private theorem r0104S0N2708 : Budget r0104Packed 104 r0104Den 0 2708 1674 := @join r0104Packed 104 r0104Den 0 1536 1172 1060 614 r0104S0N1536 r0104S1536N1172
theorem r0104 : (∑ j : Row, |coeff 104 j|) ≤ 8/10^11 :=
  close_row 104 (p:=r0104Packed) (d:=r0104Den) (b:=1674) r0104Bits r0104Scale (by decide) r0104S0N2708
#print axioms r0104
end HopfSpec.MixedReport.FrozenRows.RowBatch
