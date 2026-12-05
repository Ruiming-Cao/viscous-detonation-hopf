import Round2uBatch1315P0
import Round2uBatch1315P1
import Round2uBatch1315P2
import Round2uBatch1315P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1315S0N1536 : Budget r1315Packed 1315 r1315Den 0 1536 381 := @join r1315Packed 1315 r1315Den 0 768 768 48 333 r1315Part0 r1315Part1
private theorem r1315S1536N1172 : Budget r1315Packed 1315 r1315Den 1536 1172 797 := @join r1315Packed 1315 r1315Den 1536 768 404 772 25 r1315Part2 r1315Part3
private theorem r1315S0N2708 : Budget r1315Packed 1315 r1315Den 0 2708 1178 := @join r1315Packed 1315 r1315Den 0 1536 1172 381 797 r1315S0N1536 r1315S1536N1172
theorem r1315 : (∑ j : Row, |coeff 1315 j|) ≤ 8/10^11 :=
  close_row 1315 (p:=r1315Packed) (d:=r1315Den) (b:=1178) r1315Bits r1315Scale (by decide) r1315S0N2708
#print axioms r1315
end HopfSpec.MixedReport.FrozenRows.RowBatch
