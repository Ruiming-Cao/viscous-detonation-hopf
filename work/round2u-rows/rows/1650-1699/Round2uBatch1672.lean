import Round2uBatch1672P0
import Round2uBatch1672P1
import Round2uBatch1672P2
import Round2uBatch1672P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1672S0N1536 : Budget r1672Packed 1672 r1672Den 0 1536 96 := @join r1672Packed 1672 r1672Den 0 768 768 48 48 r1672Part0 r1672Part1
private theorem r1672S1536N1172 : Budget r1672Packed 1672 r1672Den 1536 1172 525 := @join r1672Packed 1672 r1672Den 1536 768 404 500 25 r1672Part2 r1672Part3
private theorem r1672S0N2708 : Budget r1672Packed 1672 r1672Den 0 2708 621 := @join r1672Packed 1672 r1672Den 0 1536 1172 96 525 r1672S0N1536 r1672S1536N1172
theorem r1672 : (∑ j : Row, |coeff 1672 j|) ≤ 8/10^11 :=
  close_row 1672 (p:=r1672Packed) (d:=r1672Den) (b:=621) r1672Bits r1672Scale (by decide) r1672S0N2708
#print axioms r1672
end HopfSpec.MixedReport.FrozenRows.RowBatch
