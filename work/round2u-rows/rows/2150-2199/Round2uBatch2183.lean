import Round2uBatch2183P0
import Round2uBatch2183P1
import Round2uBatch2183P2
import Round2uBatch2183P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2183S0N1536 : Budget r2183Packed 2183 r2183Den 0 1536 96 := @join r2183Packed 2183 r2183Den 0 768 768 48 48 r2183Part0 r2183Part1
private theorem r2183S1536N1172 : Budget r2183Packed 2183 r2183Den 1536 1172 168 := @join r2183Packed 2183 r2183Den 1536 768 404 143 25 r2183Part2 r2183Part3
private theorem r2183S0N2708 : Budget r2183Packed 2183 r2183Den 0 2708 264 := @join r2183Packed 2183 r2183Den 0 1536 1172 96 168 r2183S0N1536 r2183S1536N1172
theorem r2183 : (∑ j : Row, |coeff 2183 j|) ≤ 8/10^11 :=
  close_row 2183 (p:=r2183Packed) (d:=r2183Den) (b:=264) r2183Bits r2183Scale (by decide) r2183S0N2708
#print axioms r2183
end HopfSpec.MixedReport.FrozenRows.RowBatch
