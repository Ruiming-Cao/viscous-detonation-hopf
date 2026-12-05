import Round2uBatch1081P0
import Round2uBatch1081P1
import Round2uBatch1081P2
import Round2uBatch1081P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1081S0N1536 : Budget r1081Packed 1081 r1081Den 0 1536 970 := @join r1081Packed 1081 r1081Den 0 768 768 48 922 r1081Part0 r1081Part1
private theorem r1081S1536N1172 : Budget r1081Packed 1081 r1081Den 1536 1172 1383 := @join r1081Packed 1081 r1081Den 1536 768 404 1358 25 r1081Part2 r1081Part3
private theorem r1081S0N2708 : Budget r1081Packed 1081 r1081Den 0 2708 2353 := @join r1081Packed 1081 r1081Den 0 1536 1172 970 1383 r1081S0N1536 r1081S1536N1172
theorem r1081 : (∑ j : Row, |coeff 1081 j|) ≤ 8/10^11 :=
  close_row 1081 (p:=r1081Packed) (d:=r1081Den) (b:=2353) r1081Bits r1081Scale (by decide) r1081S0N2708
#print axioms r1081
end HopfSpec.MixedReport.FrozenRows.RowBatch
