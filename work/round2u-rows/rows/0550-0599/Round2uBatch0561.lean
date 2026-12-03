import Round2uBatch0561P0
import Round2uBatch0561P1
import Round2uBatch0561P2
import Round2uBatch0561P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0561S0N1536 : Budget r0561Packed 561 r0561Den 0 1536 1782 := @join r0561Packed 561 r0561Den 0 768 768 405 1377 r0561Part0 r0561Part1
private theorem r0561S1536N1172 : Budget r0561Packed 561 r0561Den 1536 1172 1349 := @join r0561Packed 561 r0561Den 1536 768 404 1324 25 r0561Part2 r0561Part3
private theorem r0561S0N2708 : Budget r0561Packed 561 r0561Den 0 2708 3131 := @join r0561Packed 561 r0561Den 0 1536 1172 1782 1349 r0561S0N1536 r0561S1536N1172
theorem r0561 : (∑ j : Row, |coeff 561 j|) ≤ 8/10^11 :=
  close_row 561 (p:=r0561Packed) (d:=r0561Den) (b:=3131) r0561Bits r0561Scale (by decide) r0561S0N2708
#print axioms r0561
end HopfSpec.MixedReport.FrozenRows.RowBatch
