import Round2uBatch0518P0
import Round2uBatch0518P1
import Round2uBatch0518P2
import Round2uBatch0518P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0518S0N1536 : Budget r0518Packed 518 r0518Den 0 1536 3087 := @join r0518Packed 518 r0518Den 0 768 768 798 2289 r0518Part0 r0518Part1
private theorem r0518S1536N1172 : Budget r0518Packed 518 r0518Den 1536 1172 2149 := @join r0518Packed 518 r0518Den 1536 768 404 2124 25 r0518Part2 r0518Part3
private theorem r0518S0N2708 : Budget r0518Packed 518 r0518Den 0 2708 5236 := @join r0518Packed 518 r0518Den 0 1536 1172 3087 2149 r0518S0N1536 r0518S1536N1172
theorem r0518 : (∑ j : Row, |coeff 518 j|) ≤ 8/10^11 :=
  close_row 518 (p:=r0518Packed) (d:=r0518Den) (b:=5236) r0518Bits r0518Scale (by decide) r0518S0N2708
#print axioms r0518
end HopfSpec.MixedReport.FrozenRows.RowBatch
