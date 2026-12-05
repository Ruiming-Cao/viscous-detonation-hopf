import Round2uBatch0999P0
import Round2uBatch0999P1
import Round2uBatch0999P2
import Round2uBatch0999P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0999S0N1536 : Budget r0999Packed 999 r0999Den 0 1536 629 := @join r0999Packed 999 r0999Den 0 768 768 48 581 r0999Part0 r0999Part1
private theorem r0999S1536N1172 : Budget r0999Packed 999 r0999Den 1536 1172 818 := @join r0999Packed 999 r0999Den 1536 768 404 793 25 r0999Part2 r0999Part3
private theorem r0999S0N2708 : Budget r0999Packed 999 r0999Den 0 2708 1447 := @join r0999Packed 999 r0999Den 0 1536 1172 629 818 r0999S0N1536 r0999S1536N1172
theorem r0999 : (∑ j : Row, |coeff 999 j|) ≤ 8/10^11 :=
  close_row 999 (p:=r0999Packed) (d:=r0999Den) (b:=1447) r0999Bits r0999Scale (by decide) r0999S0N2708
#print axioms r0999
end HopfSpec.MixedReport.FrozenRows.RowBatch
