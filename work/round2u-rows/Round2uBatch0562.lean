import Round2uBatch0562P0
import Round2uBatch0562P1
import Round2uBatch0562P2
import Round2uBatch0562P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0562S0N1536 : Budget r0562Packed 562 r0562Den 0 1536 2912 := @join r0562Packed 562 r0562Den 0 768 768 668 2244 r0562Part0 r0562Part1
private theorem r0562S1536N1172 : Budget r0562Packed 562 r0562Den 1536 1172 2298 := @join r0562Packed 562 r0562Den 1536 768 404 2273 25 r0562Part2 r0562Part3
private theorem r0562S0N2708 : Budget r0562Packed 562 r0562Den 0 2708 5210 := @join r0562Packed 562 r0562Den 0 1536 1172 2912 2298 r0562S0N1536 r0562S1536N1172
theorem r0562 : (∑ j : Row, |coeff 562 j|) ≤ 8/10^11 :=
  close_row 562 (p:=r0562Packed) (d:=r0562Den) (b:=5210) r0562Bits r0562Scale (by decide) r0562S0N2708
#print axioms r0562
end HopfSpec.MixedReport.FrozenRows.RowBatch
