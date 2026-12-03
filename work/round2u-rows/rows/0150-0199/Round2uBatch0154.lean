import Round2uBatch0154P0
import Round2uBatch0154P1
import Round2uBatch0154P2
import Round2uBatch0154P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0154S0N1536 : Budget r0154Packed 154 r0154Den 0 1536 4059 := @join r0154Packed 154 r0154Den 0 768 768 1884 2175 r0154Part0 r0154Part1
private theorem r0154S1536N1172 : Budget r0154Packed 154 r0154Den 1536 1172 2340 := @join r0154Packed 154 r0154Den 1536 768 404 2314 26 r0154Part2 r0154Part3
private theorem r0154S0N2708 : Budget r0154Packed 154 r0154Den 0 2708 6399 := @join r0154Packed 154 r0154Den 0 1536 1172 4059 2340 r0154S0N1536 r0154S1536N1172
theorem r0154 : (∑ j : Row, |coeff 154 j|) ≤ 8/10^11 :=
  close_row 154 (p:=r0154Packed) (d:=r0154Den) (b:=6399) r0154Bits r0154Scale (by decide) r0154S0N2708
#print axioms r0154
end HopfSpec.MixedReport.FrozenRows.RowBatch
