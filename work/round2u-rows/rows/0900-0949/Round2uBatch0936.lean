import Round2uBatch0936P0
import Round2uBatch0936P1
import Round2uBatch0936P2
import Round2uBatch0936P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0936S0N1536 : Budget r0936Packed 936 r0936Den 0 1536 493 := @join r0936Packed 936 r0936Den 0 768 768 48 445 r0936Part0 r0936Part1
private theorem r0936S1536N1172 : Budget r0936Packed 936 r0936Den 1536 1172 586 := @join r0936Packed 936 r0936Den 1536 768 404 561 25 r0936Part2 r0936Part3
private theorem r0936S0N2708 : Budget r0936Packed 936 r0936Den 0 2708 1079 := @join r0936Packed 936 r0936Den 0 1536 1172 493 586 r0936S0N1536 r0936S1536N1172
theorem r0936 : (∑ j : Row, |coeff 936 j|) ≤ 8/10^11 :=
  close_row 936 (p:=r0936Packed) (d:=r0936Den) (b:=1079) r0936Bits r0936Scale (by decide) r0936S0N2708
#print axioms r0936
end HopfSpec.MixedReport.FrozenRows.RowBatch
