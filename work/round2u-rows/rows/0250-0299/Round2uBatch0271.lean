import Round2uBatch0271P0
import Round2uBatch0271P1
import Round2uBatch0271P2
import Round2uBatch0271P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0271S0N1536 : Budget r0271Packed 271 r0271Den 0 1536 1245 := @join r0271Packed 271 r0271Den 0 768 768 532 713 r0271Part0 r0271Part1
private theorem r0271S1536N1172 : Budget r0271Packed 271 r0271Den 1536 1172 781 := @join r0271Packed 271 r0271Den 1536 768 404 756 25 r0271Part2 r0271Part3
private theorem r0271S0N2708 : Budget r0271Packed 271 r0271Den 0 2708 2026 := @join r0271Packed 271 r0271Den 0 1536 1172 1245 781 r0271S0N1536 r0271S1536N1172
theorem r0271 : (∑ j : Row, |coeff 271 j|) ≤ 8/10^11 :=
  close_row 271 (p:=r0271Packed) (d:=r0271Den) (b:=2026) r0271Bits r0271Scale (by decide) r0271S0N2708
#print axioms r0271
end HopfSpec.MixedReport.FrozenRows.RowBatch
