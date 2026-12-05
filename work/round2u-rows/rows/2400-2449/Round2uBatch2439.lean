import Round2uBatch2439P0
import Round2uBatch2439P1
import Round2uBatch2439P2
import Round2uBatch2439P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2439S0N1536 : Budget r2439Packed 2439 r2439Den 0 1536 96 := @join r2439Packed 2439 r2439Den 0 768 768 48 48 r2439Part0 r2439Part1
private theorem r2439S1536N1172 : Budget r2439Packed 2439 r2439Den 1536 1172 1202 := @join r2439Packed 2439 r2439Den 1536 768 404 48 1154 r2439Part2 r2439Part3
private theorem r2439S0N2708 : Budget r2439Packed 2439 r2439Den 0 2708 1298 := @join r2439Packed 2439 r2439Den 0 1536 1172 96 1202 r2439S0N1536 r2439S1536N1172
theorem r2439 : (∑ j : Row, |coeff 2439 j|) ≤ 8/10^11 :=
  close_row 2439 (p:=r2439Packed) (d:=r2439Den) (b:=1298) r2439Bits r2439Scale (by decide) r2439S0N2708
#print axioms r2439
end HopfSpec.MixedReport.FrozenRows.RowBatch
