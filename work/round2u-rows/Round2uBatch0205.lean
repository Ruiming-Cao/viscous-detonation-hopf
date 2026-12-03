import Round2uBatch0205P0
import Round2uBatch0205P1
import Round2uBatch0205P2
import Round2uBatch0205P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0205S0N1536 : Budget r0205Packed 205 r0205Den 0 1536 2262 := @join r0205Packed 205 r0205Den 0 768 768 957 1305 r0205Part0 r0205Part1
private theorem r0205S1536N1172 : Budget r0205Packed 205 r0205Den 1536 1172 1389 := @join r0205Packed 205 r0205Den 1536 768 404 1364 25 r0205Part2 r0205Part3
private theorem r0205S0N2708 : Budget r0205Packed 205 r0205Den 0 2708 3651 := @join r0205Packed 205 r0205Den 0 1536 1172 2262 1389 r0205S0N1536 r0205S1536N1172
theorem r0205 : (∑ j : Row, |coeff 205 j|) ≤ 8/10^11 :=
  close_row 205 (p:=r0205Packed) (d:=r0205Den) (b:=3651) r0205Bits r0205Scale (by decide) r0205S0N2708
#print axioms r0205
end HopfSpec.MixedReport.FrozenRows.RowBatch
