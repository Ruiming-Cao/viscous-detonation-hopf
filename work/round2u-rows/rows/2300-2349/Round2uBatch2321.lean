import Round2uBatch2321P0
import Round2uBatch2321P1
import Round2uBatch2321P2
import Round2uBatch2321P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2321S0N1536 : Budget r2321Packed 2321 r2321Den 0 1536 96 := @join r2321Packed 2321 r2321Den 0 768 768 48 48 r2321Part0 r2321Part1
private theorem r2321S1536N1172 : Budget r2321Packed 2321 r2321Den 1536 1172 283 := @join r2321Packed 2321 r2321Den 1536 768 404 48 235 r2321Part2 r2321Part3
private theorem r2321S0N2708 : Budget r2321Packed 2321 r2321Den 0 2708 379 := @join r2321Packed 2321 r2321Den 0 1536 1172 96 283 r2321S0N1536 r2321S1536N1172
theorem r2321 : (∑ j : Row, |coeff 2321 j|) ≤ 8/10^11 :=
  close_row 2321 (p:=r2321Packed) (d:=r2321Den) (b:=379) r2321Bits r2321Scale (by decide) r2321S0N2708
#print axioms r2321
end HopfSpec.MixedReport.FrozenRows.RowBatch
