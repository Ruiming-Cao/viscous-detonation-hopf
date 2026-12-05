import Round2uBatch1309P0
import Round2uBatch1309P1
import Round2uBatch1309P2
import Round2uBatch1309P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1309S0N1536 : Budget r1309Packed 1309 r1309Den 0 1536 560 := @join r1309Packed 1309 r1309Den 0 768 768 48 512 r1309Part0 r1309Part1
private theorem r1309S1536N1172 : Budget r1309Packed 1309 r1309Den 1536 1172 1292 := @join r1309Packed 1309 r1309Den 1536 768 404 1267 25 r1309Part2 r1309Part3
private theorem r1309S0N2708 : Budget r1309Packed 1309 r1309Den 0 2708 1852 := @join r1309Packed 1309 r1309Den 0 1536 1172 560 1292 r1309S0N1536 r1309S1536N1172
theorem r1309 : (∑ j : Row, |coeff 1309 j|) ≤ 8/10^11 :=
  close_row 1309 (p:=r1309Packed) (d:=r1309Den) (b:=1852) r1309Bits r1309Scale (by decide) r1309S0N2708
#print axioms r1309
end HopfSpec.MixedReport.FrozenRows.RowBatch
