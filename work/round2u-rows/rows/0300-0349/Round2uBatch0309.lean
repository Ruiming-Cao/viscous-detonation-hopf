import Round2uBatch0309P0
import Round2uBatch0309P1
import Round2uBatch0309P2
import Round2uBatch0309P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0309S0N1536 : Budget r0309Packed 309 r0309Den 0 1536 2100 := @join r0309Packed 309 r0309Den 0 768 768 793 1307 r0309Part0 r0309Part1
private theorem r0309S1536N1172 : Budget r0309Packed 309 r0309Den 1536 1172 1373 := @join r0309Packed 309 r0309Den 1536 768 404 1348 25 r0309Part2 r0309Part3
private theorem r0309S0N2708 : Budget r0309Packed 309 r0309Den 0 2708 3473 := @join r0309Packed 309 r0309Den 0 1536 1172 2100 1373 r0309S0N1536 r0309S1536N1172
theorem r0309 : (∑ j : Row, |coeff 309 j|) ≤ 8/10^11 :=
  close_row 309 (p:=r0309Packed) (d:=r0309Den) (b:=3473) r0309Bits r0309Scale (by decide) r0309S0N2708
#print axioms r0309
end HopfSpec.MixedReport.FrozenRows.RowBatch
