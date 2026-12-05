import Round2uBatch1972P0
import Round2uBatch1972P1
import Round2uBatch1972P2
import Round2uBatch1972P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1972S0N1536 : Budget r1972Packed 1972 r1972Den 0 1536 96 := @join r1972Packed 1972 r1972Den 0 768 768 48 48 r1972Part0 r1972Part1
private theorem r1972S1536N1172 : Budget r1972Packed 1972 r1972Den 1536 1172 282 := @join r1972Packed 1972 r1972Den 1536 768 404 257 25 r1972Part2 r1972Part3
private theorem r1972S0N2708 : Budget r1972Packed 1972 r1972Den 0 2708 378 := @join r1972Packed 1972 r1972Den 0 1536 1172 96 282 r1972S0N1536 r1972S1536N1172
theorem r1972 : (∑ j : Row, |coeff 1972 j|) ≤ 8/10^11 :=
  close_row 1972 (p:=r1972Packed) (d:=r1972Den) (b:=378) r1972Bits r1972Scale (by decide) r1972S0N2708
#print axioms r1972
end HopfSpec.MixedReport.FrozenRows.RowBatch
