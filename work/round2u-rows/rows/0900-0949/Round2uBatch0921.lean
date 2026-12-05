import Round2uBatch0921P0
import Round2uBatch0921P1
import Round2uBatch0921P2
import Round2uBatch0921P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0921S0N1536 : Budget r0921Packed 921 r0921Den 0 1536 1216 := @join r0921Packed 921 r0921Den 0 768 768 48 1168 r0921Part0 r0921Part1
private theorem r0921S1536N1172 : Budget r0921Packed 921 r0921Den 1536 1172 1389 := @join r0921Packed 921 r0921Den 1536 768 404 1364 25 r0921Part2 r0921Part3
private theorem r0921S0N2708 : Budget r0921Packed 921 r0921Den 0 2708 2605 := @join r0921Packed 921 r0921Den 0 1536 1172 1216 1389 r0921S0N1536 r0921S1536N1172
theorem r0921 : (∑ j : Row, |coeff 921 j|) ≤ 8/10^11 :=
  close_row 921 (p:=r0921Packed) (d:=r0921Den) (b:=2605) r0921Bits r0921Scale (by decide) r0921S0N2708
#print axioms r0921
end HopfSpec.MixedReport.FrozenRows.RowBatch
