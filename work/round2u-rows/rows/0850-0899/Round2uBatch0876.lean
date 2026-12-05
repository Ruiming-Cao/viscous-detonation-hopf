import Round2uBatch0876P0
import Round2uBatch0876P1
import Round2uBatch0876P2
import Round2uBatch0876P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0876S0N1536 : Budget r0876Packed 876 r0876Den 0 1536 550 := @join r0876Packed 876 r0876Den 0 768 768 48 502 r0876Part0 r0876Part1
private theorem r0876S1536N1172 : Budget r0876Packed 876 r0876Den 1536 1172 598 := @join r0876Packed 876 r0876Den 1536 768 404 573 25 r0876Part2 r0876Part3
private theorem r0876S0N2708 : Budget r0876Packed 876 r0876Den 0 2708 1148 := @join r0876Packed 876 r0876Den 0 1536 1172 550 598 r0876S0N1536 r0876S1536N1172
theorem r0876 : (∑ j : Row, |coeff 876 j|) ≤ 8/10^11 :=
  close_row 876 (p:=r0876Packed) (d:=r0876Den) (b:=1148) r0876Bits r0876Scale (by decide) r0876S0N2708
#print axioms r0876
end HopfSpec.MixedReport.FrozenRows.RowBatch
