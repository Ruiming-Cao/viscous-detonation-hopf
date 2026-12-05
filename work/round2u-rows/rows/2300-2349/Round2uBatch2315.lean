import Round2uBatch2315P0
import Round2uBatch2315P1
import Round2uBatch2315P2
import Round2uBatch2315P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2315S0N1536 : Budget r2315Packed 2315 r2315Den 0 1536 96 := @join r2315Packed 2315 r2315Den 0 768 768 48 48 r2315Part0 r2315Part1
private theorem r2315S1536N1172 : Budget r2315Packed 2315 r2315Den 1536 1172 185 := @join r2315Packed 2315 r2315Den 1536 768 404 58 127 r2315Part2 r2315Part3
private theorem r2315S0N2708 : Budget r2315Packed 2315 r2315Den 0 2708 281 := @join r2315Packed 2315 r2315Den 0 1536 1172 96 185 r2315S0N1536 r2315S1536N1172
theorem r2315 : (∑ j : Row, |coeff 2315 j|) ≤ 8/10^11 :=
  close_row 2315 (p:=r2315Packed) (d:=r2315Den) (b:=281) r2315Bits r2315Scale (by decide) r2315S0N2708
#print axioms r2315
end HopfSpec.MixedReport.FrozenRows.RowBatch
