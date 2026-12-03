import Round2uBatch0610P0
import Round2uBatch0610P1
import Round2uBatch0610P2
import Round2uBatch0610P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0610S0N1536 : Budget r0610Packed 610 r0610Den 0 1536 2876 := @join r0610Packed 610 r0610Den 0 768 768 542 2334 r0610Part0 r0610Part1
private theorem r0610S1536N1172 : Budget r0610Packed 610 r0610Den 1536 1172 2277 := @join r0610Packed 610 r0610Den 1536 768 404 2252 25 r0610Part2 r0610Part3
private theorem r0610S0N2708 : Budget r0610Packed 610 r0610Den 0 2708 5153 := @join r0610Packed 610 r0610Den 0 1536 1172 2876 2277 r0610S0N1536 r0610S1536N1172
theorem r0610 : (∑ j : Row, |coeff 610 j|) ≤ 8/10^11 :=
  close_row 610 (p:=r0610Packed) (d:=r0610Den) (b:=5153) r0610Bits r0610Scale (by decide) r0610S0N2708
#print axioms r0610
end HopfSpec.MixedReport.FrozenRows.RowBatch
