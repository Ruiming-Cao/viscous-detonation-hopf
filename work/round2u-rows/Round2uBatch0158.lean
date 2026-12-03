import Round2uBatch0158P0
import Round2uBatch0158P1
import Round2uBatch0158P2
import Round2uBatch0158P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0158S0N1536 : Budget r0158Packed 158 r0158Den 0 1536 4169 := @join r0158Packed 158 r0158Den 0 768 768 1881 2288 r0158Part0 r0158Part1
private theorem r0158S1536N1172 : Budget r0158Packed 158 r0158Den 1536 1172 2353 := @join r0158Packed 158 r0158Den 1536 768 404 2326 27 r0158Part2 r0158Part3
private theorem r0158S0N2708 : Budget r0158Packed 158 r0158Den 0 2708 6522 := @join r0158Packed 158 r0158Den 0 1536 1172 4169 2353 r0158S0N1536 r0158S1536N1172
theorem r0158 : (∑ j : Row, |coeff 158 j|) ≤ 8/10^11 :=
  close_row 158 (p:=r0158Packed) (d:=r0158Den) (b:=6522) r0158Bits r0158Scale (by decide) r0158S0N2708
#print axioms r0158
end HopfSpec.MixedReport.FrozenRows.RowBatch
