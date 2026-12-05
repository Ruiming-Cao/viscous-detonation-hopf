import Round2uBatch1154P0
import Round2uBatch1154P1
import Round2uBatch1154P2
import Round2uBatch1154P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1154S0N1536 : Budget r1154Packed 1154 r1154Den 0 1536 1339 := @join r1154Packed 1154 r1154Den 0 768 768 48 1291 r1154Part0 r1154Part1
private theorem r1154S1536N1172 : Budget r1154Packed 1154 r1154Den 1536 1172 2616 := @join r1154Packed 1154 r1154Den 1536 768 404 2590 26 r1154Part2 r1154Part3
private theorem r1154S0N2708 : Budget r1154Packed 1154 r1154Den 0 2708 3955 := @join r1154Packed 1154 r1154Den 0 1536 1172 1339 2616 r1154S0N1536 r1154S1536N1172
theorem r1154 : (∑ j : Row, |coeff 1154 j|) ≤ 8/10^11 :=
  close_row 1154 (p:=r1154Packed) (d:=r1154Den) (b:=3955) r1154Bits r1154Scale (by decide) r1154S0N2708
#print axioms r1154
end HopfSpec.MixedReport.FrozenRows.RowBatch
