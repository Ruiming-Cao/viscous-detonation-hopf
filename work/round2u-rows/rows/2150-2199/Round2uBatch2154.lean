import Round2uBatch2154P0
import Round2uBatch2154P1
import Round2uBatch2154P2
import Round2uBatch2154P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2154S0N1536 : Budget r2154Packed 2154 r2154Den 0 1536 96 := @join r2154Packed 2154 r2154Den 0 768 768 48 48 r2154Part0 r2154Part1
private theorem r2154S1536N1172 : Budget r2154Packed 2154 r2154Den 1536 1172 263 := @join r2154Packed 2154 r2154Den 1536 768 404 237 26 r2154Part2 r2154Part3
private theorem r2154S0N2708 : Budget r2154Packed 2154 r2154Den 0 2708 359 := @join r2154Packed 2154 r2154Den 0 1536 1172 96 263 r2154S0N1536 r2154S1536N1172
theorem r2154 : (∑ j : Row, |coeff 2154 j|) ≤ 8/10^11 :=
  close_row 2154 (p:=r2154Packed) (d:=r2154Den) (b:=359) r2154Bits r2154Scale (by decide) r2154S0N2708
#print axioms r2154
end HopfSpec.MixedReport.FrozenRows.RowBatch
