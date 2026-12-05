import Round2uBatch1207P0
import Round2uBatch1207P1
import Round2uBatch1207P2
import Round2uBatch1207P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1207S0N1536 : Budget r1207Packed 1207 r1207Den 0 1536 476 := @join r1207Packed 1207 r1207Den 0 768 768 48 428 r1207Part0 r1207Part1
private theorem r1207S1536N1172 : Budget r1207Packed 1207 r1207Den 1536 1172 845 := @join r1207Packed 1207 r1207Den 1536 768 404 820 25 r1207Part2 r1207Part3
private theorem r1207S0N2708 : Budget r1207Packed 1207 r1207Den 0 2708 1321 := @join r1207Packed 1207 r1207Den 0 1536 1172 476 845 r1207S0N1536 r1207S1536N1172
theorem r1207 : (∑ j : Row, |coeff 1207 j|) ≤ 8/10^11 :=
  close_row 1207 (p:=r1207Packed) (d:=r1207Den) (b:=1321) r1207Bits r1207Scale (by decide) r1207S0N2708
#print axioms r1207
end HopfSpec.MixedReport.FrozenRows.RowBatch
