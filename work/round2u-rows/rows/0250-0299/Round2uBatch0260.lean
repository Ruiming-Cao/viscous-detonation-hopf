import Round2uBatch0260P0
import Round2uBatch0260P1
import Round2uBatch0260P2
import Round2uBatch0260P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0260S0N1536 : Budget r0260Packed 260 r0260Den 0 1536 945 := @join r0260Packed 260 r0260Den 0 768 768 381 564 r0260Part0 r0260Part1
private theorem r0260S1536N1172 : Budget r0260Packed 260 r0260Den 1536 1172 613 := @join r0260Packed 260 r0260Den 1536 768 404 588 25 r0260Part2 r0260Part3
private theorem r0260S0N2708 : Budget r0260Packed 260 r0260Den 0 2708 1558 := @join r0260Packed 260 r0260Den 0 1536 1172 945 613 r0260S0N1536 r0260S1536N1172
theorem r0260 : (∑ j : Row, |coeff 260 j|) ≤ 8/10^11 :=
  close_row 260 (p:=r0260Packed) (d:=r0260Den) (b:=1558) r0260Bits r0260Scale (by decide) r0260S0N2708
#print axioms r0260
end HopfSpec.MixedReport.FrozenRows.RowBatch
