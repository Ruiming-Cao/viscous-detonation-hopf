import Round2uBatch0134P0
import Round2uBatch0134P1
import Round2uBatch0134P2
import Round2uBatch0134P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0134S0N1536 : Budget r0134Packed 134 r0134Den 0 1536 4189 := @join r0134Packed 134 r0134Den 0 768 768 1942 2247 r0134Part0 r0134Part1
private theorem r0134S1536N1172 : Budget r0134Packed 134 r0134Den 1536 1172 2526 := @join r0134Packed 134 r0134Den 1536 768 404 2501 25 r0134Part2 r0134Part3
private theorem r0134S0N2708 : Budget r0134Packed 134 r0134Den 0 2708 6715 := @join r0134Packed 134 r0134Den 0 1536 1172 4189 2526 r0134S0N1536 r0134S1536N1172
theorem r0134 : (∑ j : Row, |coeff 134 j|) ≤ 8/10^11 :=
  close_row 134 (p:=r0134Packed) (d:=r0134Den) (b:=6715) r0134Bits r0134Scale (by decide) r0134S0N2708
#print axioms r0134
end HopfSpec.MixedReport.FrozenRows.RowBatch
