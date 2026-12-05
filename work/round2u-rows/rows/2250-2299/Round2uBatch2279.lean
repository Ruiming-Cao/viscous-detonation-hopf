import Round2uBatch2279P0
import Round2uBatch2279P1
import Round2uBatch2279P2
import Round2uBatch2279P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2279S0N1536 : Budget r2279Packed 2279 r2279Den 0 1536 96 := @join r2279Packed 2279 r2279Den 0 768 768 48 48 r2279Part0 r2279Part1
private theorem r2279S1536N1172 : Budget r2279Packed 2279 r2279Den 1536 1172 179 := @join r2279Packed 2279 r2279Den 1536 768 404 118 61 r2279Part2 r2279Part3
private theorem r2279S0N2708 : Budget r2279Packed 2279 r2279Den 0 2708 275 := @join r2279Packed 2279 r2279Den 0 1536 1172 96 179 r2279S0N1536 r2279S1536N1172
theorem r2279 : (∑ j : Row, |coeff 2279 j|) ≤ 8/10^11 :=
  close_row 2279 (p:=r2279Packed) (d:=r2279Den) (b:=275) r2279Bits r2279Scale (by decide) r2279S0N2708
#print axioms r2279
end HopfSpec.MixedReport.FrozenRows.RowBatch
