import Round2uBatch0998P0
import Round2uBatch0998P1
import Round2uBatch0998P2
import Round2uBatch0998P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0998S0N1536 : Budget r0998Packed 998 r0998Den 0 1536 1853 := @join r0998Packed 998 r0998Den 0 768 768 48 1805 r0998Part0 r0998Part1
private theorem r0998S1536N1172 : Budget r0998Packed 998 r0998Den 1536 1172 2336 := @join r0998Packed 998 r0998Den 1536 768 404 2309 27 r0998Part2 r0998Part3
private theorem r0998S0N2708 : Budget r0998Packed 998 r0998Den 0 2708 4189 := @join r0998Packed 998 r0998Den 0 1536 1172 1853 2336 r0998S0N1536 r0998S1536N1172
theorem r0998 : (∑ j : Row, |coeff 998 j|) ≤ 8/10^11 :=
  close_row 998 (p:=r0998Packed) (d:=r0998Den) (b:=4189) r0998Bits r0998Scale (by decide) r0998S0N2708
#print axioms r0998
end HopfSpec.MixedReport.FrozenRows.RowBatch
