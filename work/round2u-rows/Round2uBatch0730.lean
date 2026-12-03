import Round2uBatch0730P0
import Round2uBatch0730P1
import Round2uBatch0730P2
import Round2uBatch0730P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0730S0N1536 : Budget r0730Packed 730 r0730Den 0 1536 2490 := @join r0730Packed 730 r0730Den 0 768 768 202 2288 r0730Part0 r0730Part1
private theorem r0730S1536N1172 : Budget r0730Packed 730 r0730Den 1536 1172 2273 := @join r0730Packed 730 r0730Den 1536 768 404 2247 26 r0730Part2 r0730Part3
private theorem r0730S0N2708 : Budget r0730Packed 730 r0730Den 0 2708 4763 := @join r0730Packed 730 r0730Den 0 1536 1172 2490 2273 r0730S0N1536 r0730S1536N1172
theorem r0730 : (∑ j : Row, |coeff 730 j|) ≤ 8/10^11 :=
  close_row 730 (p:=r0730Packed) (d:=r0730Den) (b:=4763) r0730Bits r0730Scale (by decide) r0730S0N2708
#print axioms r0730
end HopfSpec.MixedReport.FrozenRows.RowBatch
