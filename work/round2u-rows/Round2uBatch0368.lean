import Round2uBatch0368P0
import Round2uBatch0368P1
import Round2uBatch0368P2
import Round2uBatch0368P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0368S0N1536 : Budget r0368Packed 368 r0368Den 0 1536 880 := @join r0368Packed 368 r0368Den 0 768 768 311 569 r0368Part0 r0368Part1
private theorem r0368S1536N1172 : Budget r0368Packed 368 r0368Den 1536 1172 629 := @join r0368Packed 368 r0368Den 1536 768 404 604 25 r0368Part2 r0368Part3
private theorem r0368S0N2708 : Budget r0368Packed 368 r0368Den 0 2708 1509 := @join r0368Packed 368 r0368Den 0 1536 1172 880 629 r0368S0N1536 r0368S1536N1172
theorem r0368 : (∑ j : Row, |coeff 368 j|) ≤ 8/10^11 :=
  close_row 368 (p:=r0368Packed) (d:=r0368Den) (b:=1509) r0368Bits r0368Scale (by decide) r0368S0N2708
#print axioms r0368
end HopfSpec.MixedReport.FrozenRows.RowBatch
