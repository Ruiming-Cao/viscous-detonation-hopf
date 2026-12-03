import Round2uBatch0150P0
import Round2uBatch0150P1
import Round2uBatch0150P2
import Round2uBatch0150P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0150S0N1536 : Budget r0150Packed 150 r0150Den 0 1536 4158 := @join r0150Packed 150 r0150Den 0 768 768 1891 2267 r0150Part0 r0150Part1
private theorem r0150S1536N1172 : Budget r0150Packed 150 r0150Den 1536 1172 2269 := @join r0150Packed 150 r0150Den 1536 768 404 2244 25 r0150Part2 r0150Part3
private theorem r0150S0N2708 : Budget r0150Packed 150 r0150Den 0 2708 6427 := @join r0150Packed 150 r0150Den 0 1536 1172 4158 2269 r0150S0N1536 r0150S1536N1172
theorem r0150 : (∑ j : Row, |coeff 150 j|) ≤ 8/10^11 :=
  close_row 150 (p:=r0150Packed) (d:=r0150Den) (b:=6427) r0150Bits r0150Scale (by decide) r0150S0N2708
#print axioms r0150
end HopfSpec.MixedReport.FrozenRows.RowBatch
