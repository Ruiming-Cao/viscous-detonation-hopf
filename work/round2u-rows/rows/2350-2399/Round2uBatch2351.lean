import Round2uBatch2351P0
import Round2uBatch2351P1
import Round2uBatch2351P2
import Round2uBatch2351P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2351S0N1536 : Budget r2351Packed 2351 r2351Den 0 1536 96 := @join r2351Packed 2351 r2351Den 0 768 768 48 48 r2351Part0 r2351Part1
private theorem r2351S1536N1172 : Budget r2351Packed 2351 r2351Den 1536 1172 333 := @join r2351Packed 2351 r2351Den 1536 768 404 48 285 r2351Part2 r2351Part3
private theorem r2351S0N2708 : Budget r2351Packed 2351 r2351Den 0 2708 429 := @join r2351Packed 2351 r2351Den 0 1536 1172 96 333 r2351S0N1536 r2351S1536N1172
theorem r2351 : (∑ j : Row, |coeff 2351 j|) ≤ 8/10^11 :=
  close_row 2351 (p:=r2351Packed) (d:=r2351Den) (b:=429) r2351Bits r2351Scale (by decide) r2351S0N2708
#print axioms r2351
end HopfSpec.MixedReport.FrozenRows.RowBatch
