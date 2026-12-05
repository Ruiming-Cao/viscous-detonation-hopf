import Round2uBatch2087P0
import Round2uBatch2087P1
import Round2uBatch2087P2
import Round2uBatch2087P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2087S0N1536 : Budget r2087Packed 2087 r2087Den 0 1536 96 := @join r2087Packed 2087 r2087Den 0 768 768 48 48 r2087Part0 r2087Part1
private theorem r2087S1536N1172 : Budget r2087Packed 2087 r2087Den 1536 1172 228 := @join r2087Packed 2087 r2087Den 1536 768 404 203 25 r2087Part2 r2087Part3
private theorem r2087S0N2708 : Budget r2087Packed 2087 r2087Den 0 2708 324 := @join r2087Packed 2087 r2087Den 0 1536 1172 96 228 r2087S0N1536 r2087S1536N1172
theorem r2087 : (∑ j : Row, |coeff 2087 j|) ≤ 8/10^11 :=
  close_row 2087 (p:=r2087Packed) (d:=r2087Den) (b:=324) r2087Bits r2087Scale (by decide) r2087S0N2708
#print axioms r2087
end HopfSpec.MixedReport.FrozenRows.RowBatch
