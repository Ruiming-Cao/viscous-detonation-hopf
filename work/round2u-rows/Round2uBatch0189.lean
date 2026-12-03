import Round2uBatch0189P0
import Round2uBatch0189P1
import Round2uBatch0189P2
import Round2uBatch0189P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0189S0N1536 : Budget r0189Packed 189 r0189Den 0 1536 2262 := @join r0189Packed 189 r0189Den 0 768 768 977 1285 r0189Part0 r0189Part1
private theorem r0189S1536N1172 : Budget r0189Packed 189 r0189Den 1536 1172 1470 := @join r0189Packed 189 r0189Den 1536 768 404 1445 25 r0189Part2 r0189Part3
private theorem r0189S0N2708 : Budget r0189Packed 189 r0189Den 0 2708 3732 := @join r0189Packed 189 r0189Den 0 1536 1172 2262 1470 r0189S0N1536 r0189S1536N1172
theorem r0189 : (∑ j : Row, |coeff 189 j|) ≤ 8/10^11 :=
  close_row 189 (p:=r0189Packed) (d:=r0189Den) (b:=3732) r0189Bits r0189Scale (by decide) r0189S0N2708
#print axioms r0189
end HopfSpec.MixedReport.FrozenRows.RowBatch
