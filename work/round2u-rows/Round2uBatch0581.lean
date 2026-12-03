import Round2uBatch0581P0
import Round2uBatch0581P1
import Round2uBatch0581P2
import Round2uBatch0581P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0581S0N1536 : Budget r0581Packed 581 r0581Den 0 1536 1814 := @join r0581Packed 581 r0581Den 0 768 768 374 1440 r0581Part0 r0581Part1
private theorem r0581S1536N1172 : Budget r0581Packed 581 r0581Den 1536 1172 1355 := @join r0581Packed 581 r0581Den 1536 768 404 1330 25 r0581Part2 r0581Part3
private theorem r0581S0N2708 : Budget r0581Packed 581 r0581Den 0 2708 3169 := @join r0581Packed 581 r0581Den 0 1536 1172 1814 1355 r0581S0N1536 r0581S1536N1172
theorem r0581 : (∑ j : Row, |coeff 581 j|) ≤ 8/10^11 :=
  close_row 581 (p:=r0581Packed) (d:=r0581Den) (b:=3169) r0581Bits r0581Scale (by decide) r0581S0N2708
#print axioms r0581
end HopfSpec.MixedReport.FrozenRows.RowBatch
