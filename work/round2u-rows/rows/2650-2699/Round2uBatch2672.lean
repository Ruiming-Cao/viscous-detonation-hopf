import Round2uBatch2672P0
import Round2uBatch2672P1
import Round2uBatch2672P2
import Round2uBatch2672P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2672S0N1536 : Budget r2672Packed 2672 r2672Den 0 1536 96 := @join r2672Packed 2672 r2672Den 0 768 768 48 48 r2672Part0 r2672Part1
private theorem r2672S1536N1172 : Budget r2672Packed 2672 r2672Den 1536 1172 355 := @join r2672Packed 2672 r2672Den 1536 768 404 48 307 r2672Part2 r2672Part3
private theorem r2672S0N2708 : Budget r2672Packed 2672 r2672Den 0 2708 451 := @join r2672Packed 2672 r2672Den 0 1536 1172 96 355 r2672S0N1536 r2672S1536N1172
theorem r2672 : (∑ j : Row, |coeff 2672 j|) ≤ 8/10^11 :=
  close_row 2672 (p:=r2672Packed) (d:=r2672Den) (b:=451) r2672Bits r2672Scale (by decide) r2672S0N2708
#print axioms r2672
end HopfSpec.MixedReport.FrozenRows.RowBatch
