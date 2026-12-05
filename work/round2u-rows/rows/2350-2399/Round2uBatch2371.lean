import Round2uBatch2371P0
import Round2uBatch2371P1
import Round2uBatch2371P2
import Round2uBatch2371P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2371S0N1536 : Budget r2371Packed 2371 r2371Den 0 1536 96 := @join r2371Packed 2371 r2371Den 0 768 768 48 48 r2371Part0 r2371Part1
private theorem r2371S1536N1172 : Budget r2371Packed 2371 r2371Den 1536 1172 422 := @join r2371Packed 2371 r2371Den 1536 768 404 48 374 r2371Part2 r2371Part3
private theorem r2371S0N2708 : Budget r2371Packed 2371 r2371Den 0 2708 518 := @join r2371Packed 2371 r2371Den 0 1536 1172 96 422 r2371S0N1536 r2371S1536N1172
theorem r2371 : (∑ j : Row, |coeff 2371 j|) ≤ 8/10^11 :=
  close_row 2371 (p:=r2371Packed) (d:=r2371Den) (b:=518) r2371Bits r2371Scale (by decide) r2371S0N2708
#print axioms r2371
end HopfSpec.MixedReport.FrozenRows.RowBatch
