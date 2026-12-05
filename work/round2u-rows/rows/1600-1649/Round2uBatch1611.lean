import Round2uBatch1611P0
import Round2uBatch1611P1
import Round2uBatch1611P2
import Round2uBatch1611P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1611S0N1536 : Budget r1611Packed 1611 r1611Den 0 1536 96 := @join r1611Packed 1611 r1611Den 0 768 768 48 48 r1611Part0 r1611Part1
private theorem r1611S1536N1172 : Budget r1611Packed 1611 r1611Den 1536 1172 744 := @join r1611Packed 1611 r1611Den 1536 768 404 719 25 r1611Part2 r1611Part3
private theorem r1611S0N2708 : Budget r1611Packed 1611 r1611Den 0 2708 840 := @join r1611Packed 1611 r1611Den 0 1536 1172 96 744 r1611S0N1536 r1611S1536N1172
theorem r1611 : (∑ j : Row, |coeff 1611 j|) ≤ 8/10^11 :=
  close_row 1611 (p:=r1611Packed) (d:=r1611Den) (b:=840) r1611Bits r1611Scale (by decide) r1611S0N2708
#print axioms r1611
end HopfSpec.MixedReport.FrozenRows.RowBatch
