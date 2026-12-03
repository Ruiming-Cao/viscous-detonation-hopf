import Round2uBatch0448P0
import Round2uBatch0448P1
import Round2uBatch0448P2
import Round2uBatch0448P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0448S0N1536 : Budget r0448Packed 448 r0448Den 0 1536 809 := @join r0448Packed 448 r0448Den 0 768 768 262 547 r0448Part0 r0448Part1
private theorem r0448S1536N1172 : Budget r0448Packed 448 r0448Den 1536 1172 613 := @join r0448Packed 448 r0448Den 1536 768 404 588 25 r0448Part2 r0448Part3
private theorem r0448S0N2708 : Budget r0448Packed 448 r0448Den 0 2708 1422 := @join r0448Packed 448 r0448Den 0 1536 1172 809 613 r0448S0N1536 r0448S1536N1172
theorem r0448 : (∑ j : Row, |coeff 448 j|) ≤ 8/10^11 :=
  close_row 448 (p:=r0448Packed) (d:=r0448Den) (b:=1422) r0448Bits r0448Scale (by decide) r0448S0N2708
#print axioms r0448
end HopfSpec.MixedReport.FrozenRows.RowBatch
