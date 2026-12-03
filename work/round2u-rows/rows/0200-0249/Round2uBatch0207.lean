import Round2uBatch0207P0
import Round2uBatch0207P1
import Round2uBatch0207P2
import Round2uBatch0207P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0207S0N1536 : Budget r0207Packed 207 r0207Den 0 1536 1341 := @join r0207Packed 207 r0207Den 0 768 768 594 747 r0207Part0 r0207Part1
private theorem r0207S1536N1172 : Budget r0207Packed 207 r0207Den 1536 1172 782 := @join r0207Packed 207 r0207Den 1536 768 404 757 25 r0207Part2 r0207Part3
private theorem r0207S0N2708 : Budget r0207Packed 207 r0207Den 0 2708 2123 := @join r0207Packed 207 r0207Den 0 1536 1172 1341 782 r0207S0N1536 r0207S1536N1172
theorem r0207 : (∑ j : Row, |coeff 207 j|) ≤ 8/10^11 :=
  close_row 207 (p:=r0207Packed) (d:=r0207Den) (b:=2123) r0207Bits r0207Scale (by decide) r0207S0N2708
#print axioms r0207
end HopfSpec.MixedReport.FrozenRows.RowBatch
