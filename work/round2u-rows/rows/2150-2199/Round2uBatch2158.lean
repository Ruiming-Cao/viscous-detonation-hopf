import Round2uBatch2158P0
import Round2uBatch2158P1
import Round2uBatch2158P2
import Round2uBatch2158P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2158S0N1536 : Budget r2158Packed 2158 r2158Den 0 1536 96 := @join r2158Packed 2158 r2158Den 0 768 768 48 48 r2158Part0 r2158Part1
private theorem r2158S1536N1172 : Budget r2158Packed 2158 r2158Den 1536 1172 282 := @join r2158Packed 2158 r2158Den 1536 768 404 257 25 r2158Part2 r2158Part3
private theorem r2158S0N2708 : Budget r2158Packed 2158 r2158Den 0 2708 378 := @join r2158Packed 2158 r2158Den 0 1536 1172 96 282 r2158S0N1536 r2158S1536N1172
theorem r2158 : (∑ j : Row, |coeff 2158 j|) ≤ 8/10^11 :=
  close_row 2158 (p:=r2158Packed) (d:=r2158Den) (b:=378) r2158Bits r2158Scale (by decide) r2158S0N2708
#print axioms r2158
end HopfSpec.MixedReport.FrozenRows.RowBatch
