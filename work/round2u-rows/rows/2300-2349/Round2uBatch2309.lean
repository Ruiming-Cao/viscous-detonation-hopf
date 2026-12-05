import Round2uBatch2309P0
import Round2uBatch2309P1
import Round2uBatch2309P2
import Round2uBatch2309P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2309S0N1536 : Budget r2309Packed 2309 r2309Den 0 1536 96 := @join r2309Packed 2309 r2309Den 0 768 768 48 48 r2309Part0 r2309Part1
private theorem r2309S1536N1172 : Budget r2309Packed 2309 r2309Den 1536 1172 240 := @join r2309Packed 2309 r2309Den 1536 768 404 52 188 r2309Part2 r2309Part3
private theorem r2309S0N2708 : Budget r2309Packed 2309 r2309Den 0 2708 336 := @join r2309Packed 2309 r2309Den 0 1536 1172 96 240 r2309S0N1536 r2309S1536N1172
theorem r2309 : (∑ j : Row, |coeff 2309 j|) ≤ 8/10^11 :=
  close_row 2309 (p:=r2309Packed) (d:=r2309Den) (b:=336) r2309Bits r2309Scale (by decide) r2309S0N2708
#print axioms r2309
end HopfSpec.MixedReport.FrozenRows.RowBatch
