import Round2uBatch1187P0
import Round2uBatch1187P1
import Round2uBatch1187P2
import Round2uBatch1187P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1187S0N1536 : Budget r1187Packed 1187 r1187Den 0 1536 494 := @join r1187Packed 1187 r1187Den 0 768 768 48 446 r1187Part0 r1187Part1
private theorem r1187S1536N1172 : Budget r1187Packed 1187 r1187Den 1536 1172 759 := @join r1187Packed 1187 r1187Den 1536 768 404 734 25 r1187Part2 r1187Part3
private theorem r1187S0N2708 : Budget r1187Packed 1187 r1187Den 0 2708 1253 := @join r1187Packed 1187 r1187Den 0 1536 1172 494 759 r1187S0N1536 r1187S1536N1172
theorem r1187 : (∑ j : Row, |coeff 1187 j|) ≤ 8/10^11 :=
  close_row 1187 (p:=r1187Packed) (d:=r1187Den) (b:=1253) r1187Bits r1187Scale (by decide) r1187S0N2708
#print axioms r1187
end HopfSpec.MixedReport.FrozenRows.RowBatch
