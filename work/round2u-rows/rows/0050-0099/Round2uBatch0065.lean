import Round2uBatch0065P0
import Round2uBatch0065P1
import Round2uBatch0065P2
import Round2uBatch0065P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0065S0N1536 : Budget r0065Packed 65 r0065Den 0 1536 2464 := @join r0065Packed 65 r0065Den 0 768 768 1170 1294 r0065Part0 r0065Part1
private theorem r0065S1536N1172 : Budget r0065Packed 65 r0065Den 1536 1172 1382 := @join r0065Packed 65 r0065Den 1536 768 404 1357 25 r0065Part2 r0065Part3
private theorem r0065S0N2708 : Budget r0065Packed 65 r0065Den 0 2708 3846 := @join r0065Packed 65 r0065Den 0 1536 1172 2464 1382 r0065S0N1536 r0065S1536N1172
theorem r0065 : (∑ j : Row, |coeff 65 j|) ≤ 8/10^11 :=
  close_row 65 (p:=r0065Packed) (d:=r0065Den) (b:=3846) r0065Bits r0065Scale (by decide) r0065S0N2708
#print axioms r0065
end HopfSpec.MixedReport.FrozenRows.RowBatch
