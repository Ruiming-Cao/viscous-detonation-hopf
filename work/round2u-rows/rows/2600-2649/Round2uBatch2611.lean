import Round2uBatch2611P0
import Round2uBatch2611P1
import Round2uBatch2611P2
import Round2uBatch2611P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2611S0N1536 : Budget r2611Packed 2611 r2611Den 0 1536 96 := @join r2611Packed 2611 r2611Den 0 768 768 48 48 r2611Part0 r2611Part1
private theorem r2611S1536N1172 : Budget r2611Packed 2611 r2611Den 1536 1172 809 := @join r2611Packed 2611 r2611Den 1536 768 404 48 761 r2611Part2 r2611Part3
private theorem r2611S0N2708 : Budget r2611Packed 2611 r2611Den 0 2708 905 := @join r2611Packed 2611 r2611Den 0 1536 1172 96 809 r2611S0N1536 r2611S1536N1172
theorem r2611 : (∑ j : Row, |coeff 2611 j|) ≤ 8/10^11 :=
  close_row 2611 (p:=r2611Packed) (d:=r2611Den) (b:=905) r2611Bits r2611Scale (by decide) r2611S0N2708
#print axioms r2611
end HopfSpec.MixedReport.FrozenRows.RowBatch
