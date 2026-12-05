import Round2uBatch1158P0
import Round2uBatch1158P1
import Round2uBatch1158P2
import Round2uBatch1158P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1158S0N1536 : Budget r1158Packed 1158 r1158Den 0 1536 1227 := @join r1158Packed 1158 r1158Den 0 768 768 48 1179 r1158Part0 r1158Part1
private theorem r1158S1536N1172 : Budget r1158Packed 1158 r1158Den 1536 1172 2320 := @join r1158Packed 1158 r1158Den 1536 768 404 2295 25 r1158Part2 r1158Part3
private theorem r1158S0N2708 : Budget r1158Packed 1158 r1158Den 0 2708 3547 := @join r1158Packed 1158 r1158Den 0 1536 1172 1227 2320 r1158S0N1536 r1158S1536N1172
theorem r1158 : (∑ j : Row, |coeff 1158 j|) ≤ 8/10^11 :=
  close_row 1158 (p:=r1158Packed) (d:=r1158Den) (b:=3547) r1158Bits r1158Scale (by decide) r1158S0N2708
#print axioms r1158
end HopfSpec.MixedReport.FrozenRows.RowBatch
