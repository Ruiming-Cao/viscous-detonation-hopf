import Round2uBatch0672P0
import Round2uBatch0672P1
import Round2uBatch0672P2
import Round2uBatch0672P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0672S0N1536 : Budget r0672Packed 672 r0672Den 0 1536 667 := @join r0672Packed 672 r0672Den 0 768 768 112 555 r0672Part0 r0672Part1
private theorem r0672S1536N1172 : Budget r0672Packed 672 r0672Den 1536 1172 631 := @join r0672Packed 672 r0672Den 1536 768 404 606 25 r0672Part2 r0672Part3
private theorem r0672S0N2708 : Budget r0672Packed 672 r0672Den 0 2708 1298 := @join r0672Packed 672 r0672Den 0 1536 1172 667 631 r0672S0N1536 r0672S1536N1172
theorem r0672 : (∑ j : Row, |coeff 672 j|) ≤ 8/10^11 :=
  close_row 672 (p:=r0672Packed) (d:=r0672Den) (b:=1298) r0672Bits r0672Scale (by decide) r0672S0N2708
#print axioms r0672
end HopfSpec.MixedReport.FrozenRows.RowBatch
