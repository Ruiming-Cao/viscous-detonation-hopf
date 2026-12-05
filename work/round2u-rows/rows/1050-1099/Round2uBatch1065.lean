import Round2uBatch1065P0
import Round2uBatch1065P1
import Round2uBatch1065P2
import Round2uBatch1065P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1065S0N1536 : Budget r1065Packed 1065 r1065Den 0 1536 933 := @join r1065Packed 1065 r1065Den 0 768 768 48 885 r1065Part0 r1065Part1
private theorem r1065S1536N1172 : Budget r1065Packed 1065 r1065Den 1536 1172 1456 := @join r1065Packed 1065 r1065Den 1536 768 404 1431 25 r1065Part2 r1065Part3
private theorem r1065S0N2708 : Budget r1065Packed 1065 r1065Den 0 2708 2389 := @join r1065Packed 1065 r1065Den 0 1536 1172 933 1456 r1065S0N1536 r1065S1536N1172
theorem r1065 : (∑ j : Row, |coeff 1065 j|) ≤ 8/10^11 :=
  close_row 1065 (p:=r1065Packed) (d:=r1065Den) (b:=2389) r1065Bits r1065Scale (by decide) r1065S0N2708
#print axioms r1065
end HopfSpec.MixedReport.FrozenRows.RowBatch
